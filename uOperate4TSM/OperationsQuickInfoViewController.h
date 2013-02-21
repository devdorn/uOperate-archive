//
//  OperationItemActionsLog.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"
#import "OperationItemActionsLogCell.h"
#import "TsmServer.h"

@interface OperationsQuickInfoViewController : BaseUITableViewController <OperationItemActionsLogCellDelegate> 

@property (nonatomic, strong) TsmServer *currentServer;

- (id)initWithServer:(TsmServer *)server andFrame:(CGRect)frame;

@end
