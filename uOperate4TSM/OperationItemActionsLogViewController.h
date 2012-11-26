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
#import "OperationItem.h"

@interface OperationItemActionsLogViewController : BaseUITableViewController <OperationItemActionsLogCellDelegate> 

@property (nonatomic, strong) Server *currentServer;
@property (nonatomic, strong) OperationItem *currentOperationItem;
@property (nonatomic) OperationItemType currentOperationItemType;

- (id)initWithServer:(Server *)server andOperationItem:(OperationItem *)operationItem andFrame:(CGRect)frame;
- (id)initWithServer:(Server *)server andOperationItemType:(OperationItemType)operationItemType andFrame:(CGRect)frame;

@end
