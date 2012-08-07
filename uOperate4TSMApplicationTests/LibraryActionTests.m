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
    NSArray *result = [Library operationItemActionsForOperationItems:operationItems andVersion:self.currentServer.version];
    XLog(@"result.count %d", result.count);
    return result;
}

- (NSArray *)setUpOperationItems {
    self.operationItems = [[NSMutableArray alloc] init];
    Library *library = [[Library alloc] init];
    library.libraryName = @"Test";
    // default SCSI used for many tests. DON'T change!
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

- (void)_testCheckInLibVolume_SEARCH_Bulk_LibraryType_SCSI {
    if (!self.operationItemsViewController) {
        [self setUpOperationItemsViewController];
    }
    
    self.operationItemsViewController.currentActions = [self setUpActionsWithOperationItems:[self setUpOperationItems]];
    
    // ## WHITE
    
    // Get action
    OperationItemAction *operationItemAction = [self operationItemActionForName:@"CHECKIn LIBVolume"];

    // Get parameter
    OperationItemActionParameter *searchParameter =  [operationItemAction operationItemActionParameterForName:@"SEARCH"];
    
    // Set search parameter to value "Bulk"
    OperationItemActionParameterValue *value = [searchParameter operationItemActionValueWithContent:@"Bulk"];
    searchParameter.parameterValue.operationItemActionParameterValue = value;
    

    // let the operation item controller process on the changes
    [self.operationItemsViewController operationItemActionParametersViewController:nil
                        evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction];

    BOOL conditionToBeTrue = [value.content isEqualToString:@"Bulk"];
    STAssertTrue (conditionToBeTrue , @"SEARCH value should be Bulk > '%@'", value.content);
    
    // ## BLACK
    // Get action
    operationItemAction = [self operationItemActionForName:@"CHECKIn LIBVolume"];
    
    // Get parameter
    searchParameter =  [operationItemAction operationItemActionParameterForName:@"SEARCH"];
    
    // test condition library type
    self.library.libraryType = @"ACSLS";
    [self.operationItemsViewController operationItemActionParametersViewController:nil
                        evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction];

    searchParameter =  [operationItemAction operationItemActionParameterForName:@"SEARCH"];
    OperationItemActionParameterValue *value2 = searchParameter.parameterValue.operationItemActionParameterValue;
    
    conditionToBeTrue = (value2.content == nil);
    STAssertTrue(conditionToBeTrue, @"SEARCH value should be nil > '%@'", value2.content);
}

- (void)_testCheckInLibVolume_Volume_Name_SEARCH_Dependency {
    // parameter volumen_name shopuld only visible if SEARCH = NO / SEARCH = not set
    if (!self.operationItemsViewController) {
        [self setUpOperationItemsViewController];
    }
    self.operationItemsViewController.currentActions = [self setUpActionsWithOperationItems:[self setUpOperationItems]];

    // ## WHITE
    
    // Get action
    OperationItemAction *operationItemAction = [self operationItemActionForName:@"CHECKIn LIBVolume"];
    
    // Get parameter
    OperationItemActionParameter *searchParameter =  [operationItemAction operationItemActionParameterForName:@"SEARCH"];

    // Set search parameter to value "No"
    searchParameter.parameterValue.operationItemActionParameterValue = [searchParameter operationItemActionValueWithContent:@"No"];
    
    [self.operationItemsViewController operationItemActionParametersViewController:nil
                        evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction];
    
    // volume_name should be visible
    OperationItemActionParameter *volumeName = [operationItemAction operationItemActionParameterForName:@"volume_name"];
    
    BOOL conditionToBeTrue = volumeName && !volumeName.isHidden;
    STAssertTrue(conditionToBeTrue, @"volume_name should be visible > '%@'", [Common localizedBoolean:conditionToBeTrue]);
    
    // ## Black
    // Set search parameter to value "Yes"
    searchParameter.parameterValue.operationItemActionParameterValue = [searchParameter operationItemActionValueWithContent:@"Yes"];
    
    [self.operationItemsViewController operationItemActionParametersViewController:nil
                        evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction];
    
    // volume_name should not be visible
    volumeName = [operationItemAction operationItemActionParameterForName:@"volume_name"];
    
    conditionToBeTrue = volumeName && volumeName.isHidden;
    STAssertTrue(conditionToBeTrue, @"volume_name should not be visible > '%@'", [Common localizedBoolean:conditionToBeTrue]);
}

- (void)testCheckInLibVolume_Status_Cleaner_LibraryType_SCSI {
    if (!self.operationItemsViewController) {
        [self setUpOperationItemsViewController];
    }
    
    // ## WHITE
    self.operationItemsViewController.currentActions = [self setUpActionsWithOperationItems:[self setUpOperationItems]];
    
    // Get action
    OperationItemAction *operationItemAction = [self operationItemActionForName:@"CHECKIn LIBVolume"];
    
    // Get parameter
    OperationItemActionParameter *statusParam = [operationItemAction operationItemActionParameterForName:@"STATus"];

    // Get value
    OperationItemActionParameterValue *value = [statusParam operationItemActionValueWithContent:@"CLEaner"];
    
    BOOL conditionToBeTrue = value && !value.isHidden;
    STAssertTrue(conditionToBeTrue, @"CLEaner should be visible > '%@'", [Common localizedBoolean:conditionToBeTrue]);
    
    // ## BLACK
    [self setUpOperationItems];
    self.library.libraryType = @"ACSLS";
    self.operationItemsViewController.currentActions = [self setUpActionsWithOperationItems:self.operationItems];
    
    // Get action
    operationItemAction = [self operationItemActionForName:@"CHECKIn LIBVolume"];
    
    // Get parameter
    statusParam = [operationItemAction operationItemActionParameterForName:@"STATus"];
    
    // Get value
    value = [statusParam operationItemActionValueWithContent:@"CLEaner"];
    
    conditionToBeTrue = value && value.isHidden;
    STAssertTrue(conditionToBeTrue, @"CLEaner should not be visible > '%@'", [Common localizedBoolean:conditionToBeTrue]);
}


@end
