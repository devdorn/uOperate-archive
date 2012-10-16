//
//  RegistrationViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 05.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "RegistrationViewController.h"
#import "CredentialImportViewController.h"
#import "CredentialStore.h"
#import "SettingsStoreUserDefaults.h"

#define CertificatesUrl @"api/certificates"

#define RegistrationButtonText @"Register"
#define RegistrationButtonCancelText @"Cancel"

@implementation RegistrationViewController
@synthesize registerOrCancelButton = _registerOrCancelButton;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil {
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.registerOrCancelButton.possibleTitles = [NSSet setWithObjects:RegistrationButtonText, RegistrationButtonCancelText, nil];
    [self updateStatus:@""];
}

- (IBAction)startRegister:(id)sender {
    // TODO: Validation
    if (!self.serverUrlTextField.text.length) {
        return;
    }
    
    if (!self.startCodeTextField.text.length) {
        return;
    }
    
    [self.serverUrlTextField resignFirstResponder];
    
    if (self.isReceiving) {
        if (_isRegistrationProcess) {
            [self stopFinalizingRegistrationProcessWithStatus:@"Cancelled"];
        } else {
            [self stopReceiveWithStatus:@"Cancelled"];
        }
    } else {
        if (_isRegistrationProcess) {
            [self startFinalizingRegistrationProcess];
        } else {
            [self startReceive];
        }
    }
}

- (void)receiveDidStart {
    // TODO: do some HUD or spinning
    [self updateStatus:@"Receiving"];
    self.registerOrCancelButton.title = RegistrationButtonCancelText;
    [[UIApplication sharedApplication] pushNetworkActivity];
}

- (void)receiveDidStopWithStatus:(NSString *)statusString {
     XLog();
    if (statusString == nil) {
        NSString *fileMIMEType;
        CredentialImportViewController *credentialController;
        
        // If the download succeeded, try to import the credential.
        assert(self.response != nil);
        
        fileMIMEType = [[self.response MIMEType] lowercaseString];
        assert(fileMIMEType != nil);
        
        // TODO: check, if result is the actual certificate data or an JSON error (e.g. wrong startcode!)
        
        assert( [[CredentialImportViewController supportedMIMETypes] containsObject:fileMIMEType] );
        
        credentialController = [[CredentialImportViewController alloc] initWithCredentialData:_receivedData type:fileMIMEType];
        credentialController.delegate = self;
        credentialController.modalPresentationStyle = UIModalPresentationFormSheet;
        
        [self presentModalViewController:credentialController animated:YES];
        
        // continues in -credentialImport:didImportWithStatus:
        
        NSString *statusString = @"Importing credential";
        
        [self updateStatus:statusString];
        
    } else {
        // If the download failed, tell the user via an alert view.  This is a
        // less than ideal UI, but the technique used in the Get tab is not
        // appropriate here (there's nowhere to put the final status in the
        // table view).
        
        UIAlertView *alert = [UIAlertView alertViewWithTitle:@"Get Failed" message:nil
                                           cancelButtonTitle:@"OK" otherButtonTitles:nil
                                                   onDismiss:^(int buttonIndex) {} onCancel:NULL];
        [alert show];
    }
    [self updateStatus:statusString];
    self.registerOrCancelButton.title = RegistrationButtonText;
    [[UIApplication sharedApplication] popNetworkActivity];
}

- (void)finalizingRegistrationProcessDidStart {
    // TODO: do some HUD or spinning
    [self updateStatus:@"Finilizing registration process"];
    self.registerOrCancelButton.title = RegistrationButtonCancelText;
    [[UIApplication sharedApplication] pushNetworkActivity];
}

- (void)finalizingRegistrationProcessDidStopWithStatus:(NSString *)statusString {
    XLog();
    if (statusString == nil) {
        NSString *fileMIMEType;
        
        // If the download succeeded, try to import the registration data.
        assert(self.response != nil);
        
        fileMIMEType = [[self.response MIMEType] lowercaseString];
        assert(fileMIMEType != nil);
        
        // TODO: check, if result is the actual JSON data. Must be the registration feedback!
        NSString *statusString = @"Finalizing registration";
        
        [self updateStatus:statusString];
        
        // TODO: if everthing is ok save server URL (or, better, get server url from registration feedback)
        // Registration Feedback includes: server url, registration id (?), company, valid till, ???
        
        // for now, we only set a flag
        [[SettingsStoreUserDefaults sharedStore] setBool:YES forKey:@"uOperateRegistered"];
        
    } else {
        // If the download failed, tell the user via an alert view.  This is a
        // less than ideal UI, but the technique used in the Get tab is not
        // appropriate here (there's nowhere to put the final status in the
        // table view).
        
        UIAlertView *alert = [UIAlertView alertViewWithTitle:@"Get Failed" message:nil
                                           cancelButtonTitle:@"OK" otherButtonTitles:nil
                                                   onDismiss:^(int buttonIndex) {} onCancel:NULL];
        [alert show];
    }
    [self updateStatus:statusString];
    self.registerOrCancelButton.title = RegistrationButtonText;
    [[UIApplication sharedApplication] popNetworkActivity];
}

#pragma mark - Core transfer code

- (BOOL)isReceiving {
    return (self.connection != nil);
}

- (void)startReceive {
    XLog();
    _isRegistrationProcess = NO;
    BOOL success = NO;
    
    NSURL *serverUrl = [Common smartURLForString:self.serverUrlTextField.text];
    
    success = (serverUrl != nil);
    
    if (!success) {
        [self updateStatus:@"Invalid URL"];
    } else {
        serverUrl = [serverUrl URLByAppendingPathComponent:[NSString stringWithFormat:@"%@/%@",
                                                            CertificatesUrl, self.startCodeTextField.text]];
        XLog(@"Url: %@", serverUrl);
        
        NSURLRequest *request = [NSURLRequest requestWithURL:serverUrl];
        self.connection = [[NSURLConnection alloc] initWithRequest:request delegate:self];
        assert(self.connection != nil);

        _receivedData = [NSMutableData data];
        
        // Tell the UI we're receiving.
        [self receiveDidStart];
    }
}

- (void)stopReceiveWithStatus:(NSString *)statusString
// Shuts down the connection and displays the result (statusString == nil)
// or the error status (otherwise).
{
    if (self.connection != nil) {
        [self.connection cancel];
        self.connection = nil;
    }
   
    [self receiveDidStopWithStatus:statusString];
    self.response = nil;
}

- (void)startFinalizingRegistrationProcess {
    _isRegistrationProcess = YES;
    BOOL success = NO;
    NSURL *registrationUrl = [NSURL URLWithString:_registrationUrl];
    
    success = (registrationUrl != nil);
    
    if (!success) {
        [self updateStatus:@"Invalid URL"];
    } else {
        XLog(@"Url: %@", registrationUrl);
        
        NSURLRequest *request = [NSURLRequest requestWithURL:registrationUrl];
        self.connection = [[NSURLConnection alloc] initWithRequest:request delegate:self];
        assert(self.connection != nil);
        _receivedData = [NSMutableData data];
        
        // Tell the UI we're receiving.
        [self finalizingRegistrationProcessDidStart];
    }
}

- (void)stopFinalizingRegistrationProcessWithStatus:(NSString *)statusString {
    if (self.connection != nil) {
        [self.connection cancel];
        self.connection = nil;
    }
    
    [self finalizingRegistrationProcessDidStopWithStatus:statusString];
    self.response = nil;
}

- (void)connection:(NSURLConnection *)connection didReceiveResponse:(NSURLResponse *)response{
     XLog();
    // This method is called when the server has determined that it
    // has enough information to create the NSURLResponse.
    
    // It can be called multiple times, for example in the case of a
    // redirect, so each time we reset the data.
    [_receivedData setLength:0];
    
    self.response = (NSHTTPURLResponse *) response;
    
    if ((self.response.statusCode / 100) != 2) {
        [connection cancel];
        NSString *message = [NSString stringWithFormat:@"HTTP error %zd", (ssize_t) self.response.statusCode];
        [self stopReceiveWithStatus:message];
    } else {
        NSString *mimeType = [[self.response MIMEType] lowercaseString];
        XLog(@"mimeType = %@", mimeType);
        
        if (_isRegistrationProcess) {
            if (mimeType == nil) {
                [self stopFinalizingRegistrationProcessWithStatus:@"No Content-Type!"];
                // TODO Check, if mimetype is JSON! This schould be an error code or error message from the server!!
            } else if (![mimeType isEqualToString:@"application/json"]) {
                [self stopFinalizingRegistrationProcessWithStatus:[NSString stringWithFormat:@"Unsupported Content-Type (%@)", mimeType]];
            } else {
                [self updateStatus:@"Response OK."];
                _registrationUrl = [self.response.allHeaderFields objectForKey:@"Location"];
//                for (NSString *key in self.response.allHeaderFields) {
//                    id value = [self.response.allHeaderFields objectForKey:key];
//                    XLog(@"Header key:%@ value%@", key, value);
//                    
//                }
            }
        } else {
            if (mimeType == nil) {
                [self stopReceiveWithStatus:@"No Content-Type!"];
                // TODO Check, if mimetype is JSON! This schould be an error code or error message from the server!!
            } else if ([mimeType isEqualToString:@"application/json"]) {
                // Respone is ok, but we have to do something with it!!
                [self updateStatus:@"Response OK."];
            } else if (![[CredentialImportViewController supportedMIMETypes] containsObject:mimeType] ) {
                [self stopReceiveWithStatus:[NSString stringWithFormat:@"Unsupported Content-Type (%@)", mimeType]];
            } else {
                [self updateStatus:@"Response OK."];
            }
        }
    }
}

- (void)connection:(NSURLConnection *)connection didReceiveData:(NSData *)data {
    [_receivedData appendData:data];
}

- (void)connectionDidFinishLoading:(NSURLConnection *)connection  {
    XLog();
    // do something with the data
    NSString *message = [NSString stringWithFormat:@"Succeeded! Received %d bytes of data",[_receivedData length]];
    XLog(@" %@", message);
    if (_isRegistrationProcess) {
        [self stopFinalizingRegistrationProcessWithStatus:nil];
    } else {
        [self stopReceiveWithStatus:nil];
    }
}

- (void)connection:(NSURLConnection *)connection didFailWithError:(NSError *)error {
    // inform the user
    NSString *message = [NSString stringWithFormat:@"Connection failed! Error - %@ %@",
                        [error localizedDescription],
                        [[error userInfo] objectForKey:NSURLErrorFailingURLStringErrorKey]];
    XLog(@"%@", message);
    if (_isRegistrationProcess) {
        [self stopFinalizingRegistrationProcessWithStatus:message];
    } else {
        [self stopReceiveWithStatus:message];
    }
}


#if TARGET_IPHONE_SIMULATOR
//############# ONLY IN XCODE SIMULATOR! ##############
// We want to check Servertrust by OS! But we could not import certificates in Simulator
- (void)connection:(NSURLConnection *) connection didReceiveAuthenticationChallenge:(NSURLAuthenticationChallenge *)challenge {
    XLog(@"Authentication challenge with host: %@", challenge.protectionSpace.host);
    if([challenge previousFailureCount] == 0) {
        NSURLProtectionSpace *protectionSpace = [challenge protectionSpace];
        NSString *authMethod = [protectionSpace authenticationMethod];
        if(authMethod == NSURLAuthenticationMethodServerTrust ) {
            [[challenge sender] useCredential:[NSURLCredential credentialForTrust:[protectionSpace serverTrust]] forAuthenticationChallenge:challenge];
        } else if(authMethod == NSURLAuthenticationMethodClientCertificate ) {
            // we cannot provide any client certificate, becaue we are in the middle of obtaining this certificate!
             [challenge.sender continueWithoutCredentialForAuthenticationChallenge:challenge];
        }
    }
}

- (BOOL)connection:(NSURLConnection *)connection canAuthenticateAgainstProtectionSpace:(NSURLProtectionSpace *)protectionSpace{
    BOOL result = NO;
    XLog(@"canAuthenticateAgainstProtectionSpace: %@", protectionSpace.authenticationMethod);
    if ([protectionSpace authenticationMethod] == NSURLAuthenticationMethodServerTrust) {
        result= YES;
    }
    return result;
}
//###########################
#endif

#pragma mark - Credential import controller delegate
- (void)credentialImportViewController:(CredentialImportViewController *)credentialImportViewController didImportWithStatus:(CredentialImportStatus)status;
// A credential import controller delegate callback, called when the user has
// completed the import.  The status value tells us whether it was imported
// successfully, or not, or cancelled.  In the failure case we display an
// alert telling the user.
{
    [self dismissModalViewControllerAnimated:YES];
    
    switch (status) {
        case CredentialImportStatusCancelled: {
            [self updateStatus:@"Import cancelled"];
            break;
        }
        case CredentialImportStatusFailed: {
            [self updateStatus:@"Import failed"];
            UIAlertView *alert = [UIAlertView alertViewWithTitle:@"Import Failed" message:nil
                                               cancelButtonTitle:@"OK" otherButtonTitles:nil
                                                       onDismiss:^(int buttonIndex) {} onCancel:NULL];
            [alert show];
            break;
        }
        case CredentialImportStatusSucceeded: {
            [self updateStatus:@"Import succeeded"];
            [[CredentialStore sharedStore] refresh];
            // TODO: save registration state (the finalization should call the server with encrypted client data)
            // Server sends back encrypted registration data (including status). This should be saved in key-store also
            // and sets the end of successfull registration process!
            [self startFinalizingRegistrationProcess];

            break;
        }
    }
}

#pragma mark -
- (void)updateStatus:(NSString *)statusString {
    self.statusTextView.text = statusString;
    XLog(@"status: %@", statusString);
}

- (void)viewDidUnload {
    [self setRegisterOrCancelButton:nil];
    [super viewDidUnload];
    
    self.serverUrlTextField = nil;
    self.startCodeTextField = nil;
    self.statusTextView = nil;
    self.delegate = nil;
    
    if (self.connection != nil) {
        [self.connection cancel];
        self.connection = nil;
    }
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    if (Common.isIPad) {
        return YES;
    }
    return interfaceOrientation == UIInterfaceOrientationPortrait;
}

@end
