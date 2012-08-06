//
//  LibraryActionTests.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LibraryActionTests.h"
#import "Library.h"
#import "LibraryListViewController.h"
#import "OperationItemActionParametersViewController.h"
#import "OperationItemAction.h"
#import "OperationItemActionsReader.h"

@implementation LibraryActionTests

#pragma mark - SetUp

- (NSArray *)setUpActionsWithOperationItems:(NSArray *)operationItems {
    return [Library operationItemActionsForOperationItems:operationItems andVersion:self.currentServer.version];
}

- (NSArray *)setUpOperationItems {
    self.operationItems = [[NSMutableArray alloc] init];
    Library *library = [[Library alloc] init];
    library.libraryName = @"Test";
    library.libraryType = @"SCSI";
    [self.operationItems addObject:library];
    
    return self.operationItems;
}

- (Library *)library {
    return [self.operationItems objectAtIndex:0];
}

- (BaseOperationItemListViewController *)setUpOperationItemsViewController {
    self.operationItemsViewController = [[LibraryListViewController alloc] init];
    
    self.operationItemsViewController.currentServer = [self setUpServerWithVersion:@"6.3"];
    self.operationItemsViewController.currentActions = [self setUpActionsWithOperationItems:[self setUpOperationItems]];
    
    return self.operationItemsViewController;
}

- (OperationItemAction *)operationItemActionForName:(NSString *)operationItemActionName {
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:OperationItemTypeLibrary andOperationItems:self.operationItems];
    return [reader operationItemActionForName:operationItemActionName inArray:self.operationItemsViewController.currentActions];
}

#pragma mark - Tests

- (void)testCheckinLibvolume_SEARCH_Bulk_LibraryType {
    if (!self.operationItemsViewController) {
        [self setUpOperationItemsViewController];
    }

    // Setup Action
    OperationItemAction *operationItemAction = [self operationItemActionForName:@"CHECKIn LIBVolume"];
    
    self.operationItemActionParametersViewController = [[OperationItemActionParametersViewController alloc] initWithOperationItemAction:operationItemAction];
    

    [self.operationItemsViewController operationItemActionParametersViewController:self.operationItemActionParametersViewController didChangeOperationItemActionParametersOfOperationItemAction:operationItemAction];

    // bulk only, if library is type SCSI
    self.library.libraryType = @"SCSI";
}

@end
