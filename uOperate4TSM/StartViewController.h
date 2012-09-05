//
//  StartViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseViewController.h"
#import "LogInViewController.h"
#import "ServerListViewController.h"
#import "RegistrationViewController.h"

@class StartViewController;

@protocol StartViewControllerDelegate <NSObject>

- (void)startViewControllerDidFinishStartSequence:(StartViewController *)startViewControlller;

@end

@interface StartViewController : BaseViewController<LogInViewControllerDelegate, ServerListViewControllerDelegate, RegistrationViewControllerDelegate> {
    BOOL dummy;
}

@property (nonatomic, weak) id<StartViewControllerDelegate> delegate;

@end
