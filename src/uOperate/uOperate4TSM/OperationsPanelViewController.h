//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BasePanelTableViewController.h"

@class OperationsMenu;

@interface OperationsPanelViewController : BasePanelTableViewController

@property (nonatomic, strong) OperationsMenu *operationsMenu;

@end
