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
    [self initalizeSettingsTests];
    [self initalizeLibraryTests];
    
}

- (void)initalizeLibraryTests {
    NSString *selectedLibrary = @"Library Name_0";
    NSString *menu = @"Libraries";
    
    // select library menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];
    [self addScenario:[KIFTestScenario libraryScenarioToTestLibraryTypeDependentActionsWithOperationItem:selectedLibrary andServer:currentServer]];
    
    // test action
    [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"audit library"
                                                              withOperationItem:selectedLibrary
                                                                      andServer:currentServer]];

    
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemList:menu withServer:currentServer]];
    // Manual
    [self addScenario:[KIFTestScenario libraryScenarioToTestLibraryTypeDependentActionsWithOperationItem:@"Library Name_160" andServer:currentServer]];
    
}

- (void)initalizeSettingsTests {
    [self addScenario:[KIFTestScenario scenarioToTestSettingsPopUp]];
}

@end
