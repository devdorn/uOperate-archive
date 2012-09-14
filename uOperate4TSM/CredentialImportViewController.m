//
//  CredentialImportViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "CredentialImportViewController.h"

@implementation CredentialImportViewController

+ (NSSet *)supportedMIMETypes {
    static NSSet *  sSupportedCredentialTypes;
    
    if (sSupportedCredentialTypes == nil) {
        // at the moment, we only handle the pkcs12 stuff!
        sSupportedCredentialTypes = [[NSSet alloc] initWithObjects:@"application/x-pkcs12", nil];
        assert(sSupportedCredentialTypes != nil);
    }
    return sSupportedCredentialTypes;
}

- (id)initWithCredentialData:(NSData *)data type:(NSString *)type{
    assert(data != nil);
    assert(type != nil);
    assert([[[self class] supportedMIMETypes] containsObject:type]);
    
    self = [super initWithNibName:@"CredentialImportViewController" bundle:[NSBundle bundleForClass:[self class]]];
    if (self != nil) {
        _data = [data copy];
        _type = [[type lowercaseString] copy];
    }
    return self;
}

- (BOOL)isPKCS12 {
    return [self.type isEqual:@"application/x-pkcs12"];
}

#pragma mark - TextField delegate callbacks

- (BOOL)textFieldShouldClear:(UITextField *)textField {
    self.passwordIncorrectLabel.hidden = YES;
    return YES;
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    self.passwordIncorrectLabel.hidden = YES;
    return YES;
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    // PKCS#12 with an empty password is legal.
    [self import:self];
    return NO;
}


#pragma mark * Action code

- (CredentialImportStatus)importPKCS12 {
    OSStatus                err;
    CredentialImportStatus  status;
    CFArrayRef              importedItems;
    
    status = CredentialImportStatusFailed;
    
    importedItems = NULL;
    
    err = SecPKCS12Import((__bridge CFDataRef) self.data,
                          (__bridge CFDictionaryRef) [NSDictionary dictionaryWithObjectsAndKeys:
                                                      self.passwordTextField.text, kSecImportExportPassphrase, nil],
                          &importedItems);
    if (err == noErr) {
        // +++ If there are multiple identities in the PKCS#12, and adding a non-first
        // one fails, we end up with partial results.  Right now that's not an issue
        // in practice, but I might want to revisit this.
        
        for (NSDictionary * itemDict in (__bridge id) importedItems) {
            SecIdentityRef  identity;
            
            assert([itemDict isKindOfClass:[NSDictionary class]]);
            
            identity = (__bridge SecIdentityRef) [itemDict objectForKey:(__bridge NSString *) kSecImportItemIdentity];
            assert(identity != NULL);
            assert( CFGetTypeID(identity) == SecIdentityGetTypeID() );
            
            err = SecItemAdd((__bridge CFDictionaryRef) [NSDictionary dictionaryWithObjectsAndKeys:
                             (__bridge id) identity, kSecValueRef, nil], NULL);
            
            if (err == errSecDuplicateItem) {
                err = noErr;
            }
            if (err != noErr) {
                break;
            }
        }
        if (err == noErr) {
            status = CredentialImportStatusSucceeded;
        }
    } else if (err == errSecAuthFailed) {
        self.passwordIncorrectLabel.hidden = NO;
        status = CredentialImportStatusCancelled;
    }
    
    if (importedItems != NULL) {
        CFRelease(importedItems);
    }
    return status;
}


- (IBAction)import:(id)sender {
    CredentialImportStatus  status;
    
    if (self.isPKCS12) {
        status = [self importPKCS12];
    } else {
        // just in case. We don't handle other certificates!
        status = CredentialImportStatusFailed;
    }
    
    // We use CredentialImportStatusCancelled as a special token (in this context
    // only) to indicate that the user should retry their password.
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(credentialImportViewController:didImportWithStatus:)]
        && (status != CredentialImportStatusCancelled)) {
        [self.delegate credentialImportViewController:self didImportWithStatus:status];
    }
}

- (IBAction)cancel:(id)sender {
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(credentialImportViewController:didImportWithStatus:)]) {
        [self.delegate credentialImportViewController:self didImportWithStatus:CredentialImportStatusCancelled];
    }

}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    if (self.isPKCS12) {
        self.descriptionLabel.text = [NSString stringWithFormat:@"not available prior to import"];
    }
}

- (void)viewWillAppear:(BOOL)animated {
    assert(self.delegate != nil);
    
    [super viewWillAppear:animated];
    
    if (self.isPKCS12) {
        [self.passwordTextField becomeFirstResponder];
    }
    self.passwordIncorrectLabel.hidden = YES;
}

- (void)viewDidUnload {
    [super viewDidUnload];
    
    self.descriptionLabel = nil;
    self.passwordTextField = nil;
    self.passwordIncorrectLabel = nil;
    self.delegate = nil;
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    if (Common.isIPad) {
        return YES;
    }
    return interfaceOrientation == UIInterfaceOrientationPortrait;
}

@end
