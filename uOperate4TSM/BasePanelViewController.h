//
//  BasePanelViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseViewController.h"

@class Server;
@interface BasePanelViewController : BaseViewController<UISplitViewControllerDelegate>

@property (nonatomic, strong) Server *currentServer;

- (id)initWithServer:(Server *)server;

@end

