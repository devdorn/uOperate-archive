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

#define currentServer  @"Server_2"

@implementation TestController

- (void)initializeScenarios {
    [self addScenario:[KIFTestScenario scenarioToReset]];
    [self initializeSettingsTests];
    [self initializeLibrarySortTests];
    [self initializeLibraryTestsToEnsureActions];
    [self initializeLibraryActionTests];
}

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
    
    // select library menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];

    NSString *selectedLibrary;
    
    // ACSLS
    selectedLibrary = @"Library Name_0";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedLibrary];
    
    // SCSI
    selectedLibrary = @"Library Name_10";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedLibrary];
    
    // 349x
    selectedLibrary = @"Library Name_100";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedLibrary];
    
    // Manual (only label)
    selectedLibrary = @"Library Name_160";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedLibrary];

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

- (void)initializeSettingsTests {
    [self addScenario:[KIFTestScenario scenarioToTestSettingsPopUp]];
}

@end
