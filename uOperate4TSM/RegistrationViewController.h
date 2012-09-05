//
//  RegistrationViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 05.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@class RegistrationViewController;

@protocol RegistrationViewControllerDelegate <NSObject>

@required

- (void)registrationViewController:(RegistrationViewController *)registrationViewController didRegisterWithResult:(BOOL)result;
@end

@interface RegistrationViewController : UIViewController {
       NSMutableData *_receivedData;
}

@property (weak, nonatomic) IBOutlet UITextField *serverUrlTextField;
@property (weak, nonatomic) IBOutlet UITextField *startCodeTextField;
@property (weak, nonatomic) IBOutlet UIButton *registrationButton;

@property (nonatomic, weak) id <RegistrationViewControllerDelegate> delegate;
@property (nonatomic, copy) NSHTTPURLResponse *response;

- (IBAction)startRegister:(id)sender;
@end
