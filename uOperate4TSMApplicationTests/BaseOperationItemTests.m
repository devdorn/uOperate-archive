//
//  uOperate4TSMApplicationTests.m
//  uOperate4TSMApplicationTests
//
//  Created by Bernhard Dorn on 28.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItemTests.h"
#import "OperationItemActionsReader.h"

@implementation BaseOperationItemTests

- (void)setUp {
    [super setUp];
    self.appDelegate =  (AppDelegate *) [[UIApplication sharedApplication] delegate];
}

- (Server *)setUpServerWithVersion:(NSString *)version {
    self.currentServer = [[Server alloc] init];
    self.currentServer.serverName = @"TestServer";
    self.currentServer.version = version;
    
    return self.currentServer;
}

- (NSArray *)setUpOperationItems {
    return nil;    
}

- (NSArray *)setUpActionsWithOperationItems:(NSArray *)operationItems {
    return nil;
}

- (BaseOperationItemListViewController *)setUpOperationItemsViewController {
    return nil;
}

- (OperationItemAction *)operationItemActionForName:(NSString *)operationItemActionName {
    return [OperationItemActionsReader operationItemActionForName:operationItemActionName
                                                          inArray:self.operationItemsViewController.currentActions];
}


- (void)testAppDelegate {
    STAssertNotNil(_appDelegate, @"Cannot find the application delegate");
}

- (void)tearDown {
    // Tear-down code here.
    [super tearDown];
}

- (void)testExample {
//    STFail(@"Unit tests are not implemented yet in uOperate4TSMApplicationTests");
}

@end
