//
//  KIFTestStep+Library.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep+Library.h"

@implementation KIFTestStep (Library)


+ (NSArray *)libraryStepsToEnsureLibraryList {
    NSMutableArray *steps = [NSMutableArray array];

    // choose server 2
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Server_2"]];
    // choose Operational Panel
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Operational Panel"]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Operational Panel" traits:UIAccessibilityTraitButton]];
    // choose Menu Libraries
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Libraries"]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Libraries"]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Server_2 (Operational Panel)" traits:UIAccessibilityTraitButton]];
    
    return steps;
}

@end
