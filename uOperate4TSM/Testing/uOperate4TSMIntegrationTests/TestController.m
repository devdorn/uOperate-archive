//
//  TestController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TestController.h"
#import "KIFTestScenario+Common.h"
#import "KIFTestScenario+Library.h"
#import "KIFTestScenario+Path.h"
#import "KIFTestScenario+StoragePool.h"

#define currentServer  @"Server_2"

@implementation TestController

- (void)initializeScenarios {
    [self addScenario:[KIFTestScenario scenarioToReset]];

//    [self initializeSettingsTests];
//    [self initializeLibrarySortTests];
//    [self initializeLibraryTestsToEnsureActions];
//    [self initializeLibraryActionTests];
//    [self initializePathActionTests];
    [self initializeStoragePoolTest];
}

#pragma mark - library tests
- (void)initializeLibraryTestsToEnsureActions {
    NSString *selectedLibrary = @"Library Name_0";
    NSString *menu = @"Libraries";
    
    // select library menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];

    // check for actions on current library
    [self addScenario:[KIFTestScenario libraryScenarioToTestLibraryTypeDependentActionsWithOperationItem:selectedLibrary]];

    // test for action on library with type Manual
    [self addScenario:[KIFTestScenario libraryScenarioToTestLibraryTypeDependentActionsWithOperationItem:@"Library Name_160"]];
}

- (void)initializeLibrarySortTests {
    /* Test sort */
    
    NSString *menu = @"Libraries";

    // select library menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];
    // sort
    [self addScenario:[KIFTestScenario scenarionToSortListWithName:menu byColumn:@"Primary Mgr." withDirection:SortDirectionDescending]];
    [self addScenario:[KIFTestScenario scenarionToSortListWithName:menu byColumn:@"Library Name" withDirection:SortDirectionAscending]];

}

- (void)initializeLibraryActionTests {
    NSString *menu = @"Libraries";
    
    // select menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];

    NSString *selectedItem;
    
    // ACSLS
    selectedItem = @"Library Name_0";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedItem];
    
    // SCSI
    selectedItem = @"Library Name_10";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedItem];
    
    // 349x
    selectedItem = @"Library Name_100";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedItem];
    
    // Manual (only label)
    selectedItem = @"Library Name_160";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedItem];

}

- (void)initializeLibraryScenarioForActionsWithLibrary:(NSString *)libraryName {
    // test actions
    // Library Name_160 > MANUAL > only label libvolume possible
    if (![libraryName isEqualToString:@"Library Name_160"]) {
        [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"checkin libvolume"
                                                                  withOperationItem:libraryName]];
        [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"checkout libvolume"
                                                                  withOperationItem:libraryName]];
        
    }
    [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"label libvolume"
                                                              withOperationItem:libraryName]];
}

#pragma mark - path tests
- (void)initializePathActionTests {
    NSString *menu = @"Paths";
    
    // select menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];
    
    NSString *selectedItem;
    
    // desttype DRive
    selectedItem = @"Source Name_0 Destination Name_0";
    [self addScenario:[KIFTestScenario pathScenarioToTestPropertiesForAction:@"update path"
                                                              withOperationItem:selectedItem]];
    
    // desttype LIBRary
    selectedItem = @"Source Name_100 Destination Name_100";
    [self addScenario:[KIFTestScenario pathScenarioToTestPropertiesForAction:@"update path"
                                                              withOperationItem:selectedItem]];
}

- (void)initializeStoragePoolTest {
    NSString *menu = @"Storagepools";
    
    // select menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];
    
    NSString *selectedItem;
    
    // ensure detail labels
//  Pooltype primary accessStrategy: seqential
    selectedItem = @"Test_P_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDetailLabelsForItem:selectedItem]];

//  Pooltype primary accessStrategy: random
    selectedItem = @"Test_P_R_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDetailLabelsForItem:selectedItem]];

//  Pooltype !primary accessStrategy: seqential
    selectedItem = @"Test_C_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDetailLabelsForItem:selectedItem]];
    
//  Pooltype !primary accessStrategy: random
    selectedItem = @"Test_AD_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDetailLabelsForItem:selectedItem]];
    
//  check actions

//  Pooltype primary
    // dataformat native or nonblock
    selectedItem = @"Test_P_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDetailLabelsForItem:selectedItem]];
    
    // dataformat !native and !nonblock
    // dataformat netappdump, celeradump, ndmpdum
    // dataformat !netappdump, !celeradump, !ndmpdum

//  Pooltype !primary
    selectedItem = @"Test_C_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDetailLabelsForItem:selectedItem]];
    
//  Devclass centera

//  AccessStrategy=sequential
//  AccessStrategy=random
    
    
}

#pragma mark - settings test
- (void)initializeSettingsTests {
    [self addScenario:[KIFTestScenario scenarioToTestSettingsPopUp]];
}

@end
