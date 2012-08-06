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
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"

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
    return self.operationItemsViewController;
}

#pragma mark - Tests

- (void)testCheckInLibVolume_SEARCH_Bulk_LibraryType_SCSI {
    [self setUpOperationItemsViewController];
    
    // SCSI Library
    NSMutableArray *operationItems = [[NSMutableArray alloc] init];
    Library *library = [[Library alloc] init];
    library.libraryName = @"Test";
    library.libraryType = @"SCSI";
    [operationItems addObject:library];
    
    self.operationItemsViewController.currentActions = [self setUpActionsWithOperationItems:operationItems];
    
    // ## WHITE
    
    // Get action
    OperationItemAction *operationItemAction = [self operationItemActionForName:@"CHECKIn LIBVolume"];

    // Get parameter
    OperationItemActionParameter *searchParameter =  [operationItemAction operationItemActionParameterForName:@"SEARCH"];
    
    // Set search parameter to value "Bulk"
    OperationItemActionParameterValue *value = [searchParameter operationItemActionValueWithContent:@"Bulk"];
    searchParameter.parameterValue.operationItemActionParameterValue = value;
    
    // create the parameter controller
    self.operationItemActionParametersViewController = [[OperationItemActionParametersViewController alloc] initWithOperationItemAction:operationItemAction];


    // let the operation item controller process on the changes
    [self.operationItemsViewController operationItemActionParametersViewController:self.operationItemActionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction];
    
    STAssertTrue ([value.content isEqualToString:@"Bulk"] , @"SEARCH value should be Bulk > '%@'", value.content);
    
    // ## BLACK
    // Get action
    operationItemAction = [self operationItemActionForName:@"CHECKIn LIBVolume"];
    
    // Get parameter
    searchParameter =  [operationItemAction operationItemActionParameterForName:@"SEARCH"];
    
    // test condition library type
    library.libraryType = @"ACSLS";
    [self.operationItemsViewController operationItemActionParametersViewController:self.operationItemActionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction];

    searchParameter =  [operationItemAction operationItemActionParameterForName:@"SEARCH"];
    OperationItemActionParameterValue *value2 = searchParameter.parameterValue.operationItemActionParameterValue;
    
    STAssertTrue((value2.content == nil), @"SEARCH value should be nil > '%@'", value2.content);
}

@end
