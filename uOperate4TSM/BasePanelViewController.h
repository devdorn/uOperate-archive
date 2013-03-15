//
//  BasePanelViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "BaseViewController.h"
#import "TsmServer.h"

@interface BasePanelViewController : BaseViewController<UISplitViewControllerDelegate, UIPopoverControllerDelegate>

@property (nonatomic, strong) TsmServer *currentServer;
@property (nonatomic, strong) UIBarButtonItem *actionLogButton;
@property (nonatomic, strong) UIPopoverController *infoPopover;
@property (nonatomic, getter = isLoading) BOOL loading;

- (id)initWithServer:(TsmServer *)server;

@end
