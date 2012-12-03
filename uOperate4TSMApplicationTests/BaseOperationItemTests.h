//
//  uOperate4TSMApplicationTests.h
//  uOperate4TSMApplicationTests
//
//  Created by Bernhard Dorn on 28.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <SenTestingKit/SenTestingKit.h>
#import "BaseOperationItemListViewController.h"
#import "TsmServer.h"
#import "AppDelegate.h"

@interface BaseOperationItemTests : SenTestCase

@property (nonatomic, strong) TsmServer *currentServer;
@property (nonatomic, strong) NSMutableArray *operationItems;
@property (nonatomic, strong) BaseOperationItemListViewController *operationItemsViewController;
@property (nonatomic, strong) AppDelegate *appDelegate;

- (TsmServer *)setUpServerWithVersion:(NSString *)version;
- (NSArray *)setUpActionsWithOperationItems:(NSArray *)operationItems;
- (NSArray *)setUpOperationItems;
- (OperationItemAction *)operationItemActionForName:(NSString *)operationItemActionName;
- (BaseOperationItemListViewController *)setUpOperationItemsViewController;

@end