//
//  MessagePanelViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BasePanelViewController.h"

@class TsmServer;

@interface StatusPanelViewController : BasePanelViewController

@property (nonatomic, strong) UITextView *systemMessageTextView;

- (id)initWithServer:(TsmServer *)server;

@end
