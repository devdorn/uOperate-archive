//
//  LogInViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

@class AuthenticationViewController;

@protocol AuthenticationControllerDelegate <NSObject>

@required

- (void)authenticationView:(AuthenticationViewController *)controller didEnterCredential:(NSURLCredential *)credential;
// Called by AuthenticationController when the user either taps Cancel or
// Log In.  credential will be nil in the cancel case.

@optional

- (void)authenticationViewDidDisappear:(AuthenticationViewController *)controller;
// Called by AuthenticationController when the view disappears.

@end

@interface AuthenticationViewController : UIViewController

@property (weak, nonatomic) IBOutlet UITextField *usernameTextField;
@property (weak, nonatomic) IBOutlet UITextField *passwordTextField;

@property (nonatomic, strong, readonly)  NSURLAuthenticationChallenge *challenge;
// This is the challenge passed to -initWithChallenge:.

@property (nonatomic, assign, readwrite) NSURLCredentialPersistence  persistence;
// This allows you to control persistence of credential created by this class.
// You typically set this before activating the view controller, although it
// will be effective up to the point that credential is created.

@property (nonatomic, strong, readonly)  NSURLCredential *credential;
// The credential created by the user.  This will be nil if the taps Cancel, or
// if prior to the -authenticationView:didEnterCredential: delegate callback.

@property (nonatomic, weak) id<AuthenticationControllerDelegate> delegate;

- (id)initWithChallenge:(NSURLAuthenticationChallenge *)challenge;

- (IBAction)logIn:(id)sender;
- (IBAction)cancel:(id)sender;

@end
