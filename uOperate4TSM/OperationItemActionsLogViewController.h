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

@interface OperationItemActionsLogViewController : BaseUITableViewController <OperationItemActionsLogCellDelegate> 

@property (nonatomic, strong) NSMutableArray *operationItemLogItems;

- (id)initWithOperationItemLogItems:(NSMutableArray *)operationItemLogItems andFrame:(CGRect)frame;

@end
