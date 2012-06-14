//
//  MessagePanelViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseUIViewController.h"

@class Server;

@interface MessagesPanelViewController : BaseUIViewController

@property (nonatomic, strong) Server *currentServer;

- (id)initWithServer:(Server *)server;

@end
