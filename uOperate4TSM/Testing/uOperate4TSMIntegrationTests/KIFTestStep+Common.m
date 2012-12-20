//
//  KIFTestStep+Additions.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep+Common.h"
#import "SettingsManager.h"

@implementation KIFTestStep (Common)

+ (NSArray *)stepsToReset {
     NSMutableArray *steps = [NSMutableArray array];
    [steps addObject:[KIFTestStep stepWithDescription:@"Reset the application state." executionBlock:^(KIFTestStep *step, NSError **error) {
        BOOL successfulReset = YES;
        
        // Do the actual reset for your app. Set successfulReset = NO if it fails.
        NSString *appDomain = [[NSBundle mainBundle] bundleIdentifier];
        [[NSUserDefaults standardUserDefaults] removePersistentDomainForName:appDomain];
        
        [SettingsManager sharedManager].useDemoData = YES;
        
        KIFTestCondition(successfulReset, error, @"Failed to reset the application.");
        
        return KIFTestStepResultSuccess;
    }]];
    
    [steps addObjectsFromArray:[self stepsToEnsureServerList]];
    return steps;
}

+ (NSArray *)stepsToEnsureServerList {
    NSMutableArray *steps = [NSMutableArray array];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Choose Server"]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Server_0"]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Server_1"]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Server_2"]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Done adding server" traits:UIAccessibilityTraitButton]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"TSM Instances"]];
        
    return steps;
}

+ (NSArray *)stepsToEnsureOperationalPanel {
    NSMutableArray *steps = [NSMutableArray array];
    NSString *panelHeadline = @"Operational Panel";
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:panelHeadline]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:panelHeadline]];
    return steps;
}

+ (NSArray *)stepsToTapDoneOnKeyboard {
    NSMutableArray *steps = [NSMutableArray array];

    if (Common.isIPad) {
        // Fake "done" Button horizontal iPad because it doesn't work in simulator :(
        [steps addObject:[KIFTestStep stepToTapScreenAtPoint:CGPointMake(178, 866)]];
    } else {
        assert([[UITextInputMode currentInputMode].primaryLanguage hasPrefix:@"en"]);
        
        NSString *doneLabel = @"done";
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:doneLabel]];
        [steps addObject:[KIFTestStep stepToWaitForAbsenceOfViewWithAccessibilityLabel:doneLabel]];
    }
    
    return steps;
}

@end
