//
//  ServerListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BasePanelViewController.h"

@class OperationsMenu;
@class Server; 

@interface OperationsPanelViewController : BasePanelViewController

@property (nonatomic, strong) OperationsMenu *operationsMenu;

- (id)initWithOperationsMenu:(OperationsMenu *)operationsMenu andStyle:(UITableViewStyle)style;

@end
