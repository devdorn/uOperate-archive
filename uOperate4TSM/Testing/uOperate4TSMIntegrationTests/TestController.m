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
    [self initializeLibraryTests1];
    [self initializeLibraryTests2];
}

- (void)initializeLibraryTests1 {
    NSString *selectedLibrary = @"Library Name_0";
    NSString *menu = @"Libraries";
    
    /* Test actions */
    
    // select library menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];

    // check for actions on current library
    [self addScenario:[KIFTestScenario libraryScenarioToTestLibraryTypeDependentActionsWithOperationItem:selectedLibrary]];
    
    // test for action on library with type Manual
    [self addScenario:[KIFTestScenario libraryScenarioToTestLibraryTypeDependentActionsWithOperationItem:@"Library Name_160"]];

    // select library menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];
    
    // test actions
    [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"audit library"
                                                              withOperationItem:selectedLibrary]];

    /* Test sort */
    
    // select library menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];
    // sort
    [self addScenario:[KIFTestScenario scenarionToSortListWithName:menu byColumn:@"Primary Mgr." withDirection:SortDirectionDescending]];
    [self addScenario:[KIFTestScenario scenarionToSortListWithName:menu byColumn:@"Library Name" withDirection:SortDirectionAscending]];
}

- (void)initializeLibraryTests2 {
    NSString *selectedLibrary = @"Library Name_0";
    NSString *menu = @"Libraries";
    
    /* Test actions */
    
    // select library menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];
    
    // test actions
    [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"checkin libvolume"
                                                              withOperationItem:selectedLibrary]];
    [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"checkout libvolume"
                                                             withOperationItem:selectedLibrary]];
    [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"label libvolume"
                                                             withOperationItem:selectedLibrary]];
}

- (void)initializeSettingsTests {
    [self addScenario:[KIFTestScenario scenarioToTestSettingsPopUp]];
}

@end
