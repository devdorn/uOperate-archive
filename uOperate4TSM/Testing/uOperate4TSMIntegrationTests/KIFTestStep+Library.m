//
//  KIFTestStep+Library.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep+Library.h"
#import "KIFTestStep+Common.h"

@implementation KIFTestStep (Library)

+ (NSArray *)libraryStepsToEnsureLibraryListWithServer:(NSString *)serverId {
    NSMutableArray *steps = [NSMutableArray array];

    // choose server 2
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:serverId]];
    
    // choose Operational Panel
    [steps addObjectsFromArray:[KIFTestStep stepsToEnsureOperationalPanel]];

    // choose Menu Libraries
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Libraries"]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Libraries"]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Back" traits:UIAccessibilityTraitButton]];
    
    return steps;
}

@end
