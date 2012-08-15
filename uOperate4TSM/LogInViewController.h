//
//  LogInViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

@class LogInViewController;

@protocol LogInViewControllerDelegate <NSObject>

- (void)logInViewController:(LogInViewController *)logInViewController didFinishLogin:(id)token;

@end

@interface LogInViewController : UIViewController

@property (weak, nonatomic) IBOutlet UIButton *logInButton;

@property (nonatomic, weak) id<LogInViewControllerDelegate> delegate;

- (IBAction)logIn:(id)sender;

@end
