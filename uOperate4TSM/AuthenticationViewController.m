//
//  LogInViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "AuthenticationViewController.h"

@interface AuthenticationViewController () <UITextFieldDelegate>

@property (nonatomic, strong, readwrite) NSURLCredential *credential; // readwrite for internal clients

@end

@implementation AuthenticationViewController

- (id)initWithChallenge:(NSURLAuthenticationChallenge *)challenge {
    assert(challenge != nil);
    
    self = [super initWithNibName:@"AuthenticationViewController" bundle:[NSBundle bundleForClass:[self class]]];
    if (self != nil) {
        _challenge = challenge;
    }
    return self;
}

- (void)viewDidLoad{
    [super viewDidLoad];
    // Setup the user name and password fields from the proposed credential (if any).
    NSURLCredential * proposedCredential = nil;
    NSString *proposedUser = nil;
    NSString *proposedPassword = nil;
    
    proposedCredential = [self.challenge proposedCredential];
    if (proposedCredential != nil) {
        proposedUser     = [proposedCredential user];
        proposedPassword = [proposedCredential password];
    }
    
    if ( (proposedUser != nil) && ([proposedUser length] != 0) ) {
        self.usernameTextField.text = proposedUser;
    }
    if ( (proposedPassword != nil) && ([proposedPassword length] != 0) ) {
        self.passwordTextField.text = proposedPassword;
    }
}

- (void)viewWillAppear:(BOOL)animated {
    assert(self.delegate != nil);
    
    [super viewWillAppear:animated];
    
    // If there's already a user, put the focus on the password field.
    
    if ( [self.usernameTextField.text length] == 0 ) {
        [self.usernameTextField becomeFirstResponder];
    } else {
        [self.passwordTextField becomeFirstResponder];
    }
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(authenticationViewDidDisappear:)] ) {
        [self.delegate authenticationViewDidDisappear:self];
    }
}

#pragma mark - Text field delegate callbacks

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    assert( (textField == self.usernameTextField) || (textField == self.passwordTextField) );
    
    if (textField == self.usernameTextField) {
        // If the focus is on the user field, switch it to the password field.
        [self.passwordTextField becomeFirstResponder];
    } else if (textField == self.passwordTextField) {
        // If the focus is on the password field, treat the return as equivalent
        // to tapping Log In.
        [self logIn:self];
    } else {
        assert(NO);
    }
    return NO;
}

#pragma mark - Action code

- (IBAction)logIn:(id)sender {
    // TODO: authenticate against server
    
    // dummy!
//    id token = [[NSObject alloc] init];
//    if (self.delegate
//        && [self.delegate conformsToProtocol:@protocol(LogInViewControllerDelegate)]
//        && [self.delegate respondsToSelector:@selector(logInViewController:didFinishLogin:)]) {
//        [self.delegate logInViewController:self didFinishLogin:token];
//    }
    
    NSString *user;
    NSString *password;
    
    // Get the user name and password, treating with nil as the empty string.
    user = self.usernameTextField.text;
    if (user == nil) {
        user = @"";
    }
    
    password = self.passwordTextField.text;
    if (password == nil) {
        password = @"";
    }
    
    // Create the credential.
    assert(self.credential == nil);
    self.credential = [NSURLCredential credentialWithUser:user password:password persistence:self.persistence];
    assert(self.credential != nil);
    
    // Tell the delegate.
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(authenticationView:didEnterCredential:)]) {
        [self.delegate authenticationView:self didEnterCredential:self.credential];
    }
}

- (IBAction)cancel:(id)sender {
    // Tell the delegate.
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(authenticationView:didEnterCredential:)]) {
        [self.delegate authenticationView:self didEnterCredential:nil];
    }
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    if (Common.isIPad) {
        return YES;
    }
    return interfaceOrientation == UIInterfaceOrientationPortrait;
}

- (void)viewDidUnload {
    [super viewDidUnload];
    
    self.passwordTextField = nil;
    self.usernameTextField = nil;
    self.delegate = nil;
}
@end
