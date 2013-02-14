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
#import "BaseOperationItem.h"

@interface OperationItemActionsLogViewController : BaseUITableViewController <OperationItemActionsLogCellDelegate> 

@property (nonatomic, strong) TsmServer *currentServer;
@property (nonatomic, strong) BaseOperationItem *currentOperationItem;
@property (nonatomic) OperationItemType currentOperationItemType;

- (id)initWithServer:(TsmServer *)server andOperationItem:(BaseOperationItem *)operationItem andFrame:(CGRect)frame;
- (id)initWithServer:(TsmServer *)server andOperationItemType:(OperationItemType)operationItemType andFrame:(CGRect)frame;

@end
