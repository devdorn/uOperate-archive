//
//  RegistrationViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 05.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "RegistrationViewController.h"
#include "TargetConditionals.h"

#define CertificatesUrl @"api/certificates"

@implementation RegistrationViewController

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
    }
    return self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
}

- (IBAction)startRegister:(id)sender {

    // TODO: Validation
    if (!self.serverUrlTextField.text.length) {
        return;
    }
    
    if (!self.startCodeTextField.text.length) {
        return;
    }
    
    // Create the request.
    NSString *completeUrlString = [NSString stringWithFormat:@"%@/%@/%@",
                                   [Common smartURLForString:self.serverUrlTextField.text],
                                   CertificatesUrl,
                                   self.startCodeTextField.text];
    XLog(@"Url: %@", completeUrlString);
    
    NSURLRequest *request = [NSURLRequest requestWithURL:[NSURL URLWithString:completeUrlString]];
    NSURLConnection *connection = [[NSURLConnection alloc] initWithRequest:request delegate:self];
    
    if (connection) {
        // Create the NSMutableData to hold the received data.
        // receivedData is an instance variable declared elsewhere.
        _receivedData = [NSMutableData data];
    } else {
        // Inform the user that the connection failed.
        UIAlertView *alert = [UIAlertView alertViewWithTitle:@"Error" message:@"Cannot connect!" cancelButtonTitle:@"OK" otherButtonTitles:nil onDismiss:^(int buttonIndex) {
            if (self.delegate && [self.delegate respondsToSelector:@selector(registrationViewController:didRegisterWithResult:)]) {
                [self.delegate registrationViewController:self didRegisterWithResult:NO];
            }
        } onCancel:NULL];
        
        
        [alert show];
    }
}

- (void)connection:(NSURLConnection *)connection didReceiveResponse:(NSURLResponse *)response{
    // This method is called when the server has determined that it
    // has enough information to create the NSURLResponse.
    
    // It can be called multiple times, for example in the case of a
    // redirect, so each time we reset the data.
    [_receivedData setLength:0];
    
    self.response = (NSHTTPURLResponse *) response;
    
    if ((self.response.statusCode / 100) != 2) {
        [connection cancel];
        NSString *message = [NSString stringWithFormat:@"HTTP error %zd", (ssize_t) self.response.statusCode];
        UIAlertView *alert = [UIAlertView alertViewWithTitle:@"Error" message:message cancelButtonTitle:nil
                                           otherButtonTitles:[NSArray arrayWithObject:@"OK"]
                                                   onDismiss:^(int buttonIndex) {
                                                       XLog(@"Error!");
                                                       if (self.delegate && [self.delegate respondsToSelector:@selector(registrationViewController:didRegisterWithResult:)]) {
                                                           [self.delegate registrationViewController:self didRegisterWithResult:NO];
                                                       }
                                                   } onCancel:NULL];
        
        [alert show];
    } else {
        NSString *  fileMIMEType;
        
        fileMIMEType = [[self.response MIMEType] lowercaseString];
        if (fileMIMEType) {
            XLog(@"Content-Type (%@)", fileMIMEType);
        }
    }
}

- (void)connection:(NSURLConnection *)connection didReceiveData:(NSData *)data {
    [_receivedData appendData:data];
}

- (void)connection:(NSURLConnection *)connection didFailWithError:(NSError *)error {
    // inform the user
    NSString *message = [NSString stringWithFormat:@"Connection failed! Error - %@ %@",
                        [error localizedDescription],
                        [[error userInfo] objectForKey:NSURLErrorFailingURLStringErrorKey]];
    
   UIAlertView *alert = [UIAlertView alertViewWithTitle:@"Error" message:message cancelButtonTitle:nil
                  otherButtonTitles:[NSArray arrayWithObject:@"OK"]
                          onDismiss:^(int buttonIndex) {
                              if (self.delegate && [self.delegate respondsToSelector:@selector(registrationViewController:didRegisterWithResult:)]) {
                                  [self.delegate registrationViewController:self didRegisterWithResult:NO];
                              }
                          } onCancel:NULL];
    
    [alert show];
}


#if TARGET_IPHONE_SIMULATOR
//############# ONLY IN XCODE SIMULATOR! ##############
// We want to check Servertrust be OS! But we could not import cvertificates in Simulator
- (void)connection:(NSURLConnection *) connection didReceiveAuthenticationChallenge:(NSURLAuthenticationChallenge *)challenge {
    XLog(@"Authentication challenge with host: %@", challenge.protectionSpace.host);
    if([challenge previousFailureCount] == 0) {
        NSURLProtectionSpace *protectionSpace = [challenge protectionSpace];
        NSString *authMethod = [protectionSpace authenticationMethod];
        if(authMethod == NSURLAuthenticationMethodServerTrust ) {
            [[challenge sender] useCredential:[NSURLCredential credentialForTrust:[protectionSpace serverTrust]] forAuthenticationChallenge:challenge];
        } else if(authMethod == NSURLAuthenticationMethodClientCertificate ) {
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

- (void)connectionDidFinishLoading:(NSURLConnection *)connection  {
    // do something with the data
    NSString *message = [NSString stringWithFormat:@"Succeeded! Received %d bytes of data",[_receivedData length]];
    
    UIAlertView *alert = [UIAlertView alertViewWithTitle:@"" message:message cancelButtonTitle:@"OK" otherButtonTitles:nil onDismiss:^(int buttonIndex) {
        if (self.delegate && [self.delegate respondsToSelector:@selector(registrationViewController:didRegisterWithResult:)]) {
            [self.delegate registrationViewController:self didRegisterWithResult:YES];
        }
    } onCancel:NULL];

    [alert show];
    
    // TODO: check, if result is the actual certificate data or an JSON error (e.g. wrong startcode!)
}

- (void)updateStatus:(NSString *)statusString {
    self.statusTextView.text = statusString;
    XLog(@"status: %@", statusString);
}

- (void)viewDidUnload {
    [super viewDidUnload];
    
    self.serverUrlTextField = nil;
    self.startCodeTextField = nil;
    self.statusTextView = nil;
    self.delegate = nil;
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    if (Common.isIPad) {
        return YES;
    }
    return interfaceOrientation == UIInterfaceOrientationPortrait;
}

@end
