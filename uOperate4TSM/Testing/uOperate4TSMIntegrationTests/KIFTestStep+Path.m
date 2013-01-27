//
//  KIFTestStep+Path.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep+Path.h"
#import "KIFTestStep+Common.h"
#import "TestHelper.h"

@implementation KIFTestStep (Path)

+ (NSArray *)pathStepsToEnsureParameterForDestType:(NSString *)destType {
    NSMutableArray *steps = [NSMutableArray array];
    
    if ([Common string:destType isEqualToString:@"DRive"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"LIBRary"]];
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"DIRectory"]];
        
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"EXTERNALManager"]];
        
    } else if ([Common string:destType isEqualToString:@"LIBRary"]){
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"LIBRary"]];
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:@"DIRectory"]];
        
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"EXTERNALManager"]];
    }
    
    return steps;
}

@end
