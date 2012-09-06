//
//  RegistrationViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 05.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "CredentialImportViewController.h"

@class RegistrationViewController;

@protocol RegistrationViewControllerDelegate <NSObject>

@required

- (void)registrationViewController:(RegistrationViewController *)registrationViewController didRegisterWithResult:(BOOL)result;
@end

@interface RegistrationViewController : UIViewController <CredentialImportViewControllerDelegate> {
    NSMutableData *_receivedData;
    BOOL _isRegistrationProcess;
    NSString *_registrationUrl;
}

@property (weak, nonatomic) IBOutlet UITextField *serverUrlTextField;
@property (weak, nonatomic) IBOutlet UITextField *startCodeTextField;
@property (weak, nonatomic) IBOutlet UITextView *statusTextView;
@property (weak, nonatomic) IBOutlet UIBarButtonItem *registerOrCancelButton;

@property (nonatomic, weak) id <RegistrationViewControllerDelegate> delegate;
@property (nonatomic, strong) NSHTTPURLResponse *response;
@property (nonatomic, strong) NSURLConnection *connection;

- (IBAction)startRegister:(id)sender;
@end
