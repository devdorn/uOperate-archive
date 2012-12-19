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

@implementation TestController

- (void)initializeScenarios {
    [self addScenario:[KIFTestScenario scenarioToReset]];
    [self addScenario:[KIFTestScenario scenarioToTestSettingsPopUp]];
    [self addScenario:[KIFTestScenario libraryScenarioToShowList]];
}

@end
