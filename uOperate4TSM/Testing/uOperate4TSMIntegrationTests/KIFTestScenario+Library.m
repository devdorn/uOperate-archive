//
//  KIFTestScenario+Library.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestScenario+Library.h"
#import "KIFTestStep+Library.h"

@implementation KIFTestScenario (Library)

+ (id)libraryScenarioToShowListWithServer:(NSString *)serverId {
    KIFTestScenario *scenario = [KIFTestScenario scenarioWithDescription:@"Show Library List"];
    [scenario addStepsFromArray:[KIFTestStep libraryStepsToEnsureLibraryListWithServer:serverId]];
    return scenario;
}

+ (id)libraryScenarioToShowList {
    return [KIFTestScenario libraryScenarioToShowListWithServer:@"Server_2"];
}

@end
