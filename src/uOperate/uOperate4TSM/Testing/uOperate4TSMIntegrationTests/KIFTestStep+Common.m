//
//  KIFTestStep+Additions.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep+Common.h"
#import "SettingsManager.h"
#import "TestHelper.h"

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

+ (NSArray *)stepsForIPhoneToGetBackToServerMenueFromOperationalPanelWithServer:(NSString *)currentServer {
   return [KIFTestStep stepsForIPhoneToGetBackToServerMenueFromOperationalPanelWithServer:currentServer withSubMenue:nil];
}

+ (NSArray *)stepsForIPhoneToGetBackToServerMenueFromOperationalPanelWithServer:(NSString *)currentServer withSubMenue:(NSString *)subMenueName {
    
    NSMutableArray *steps = [NSMutableArray array];
    
    if (subMenueName) {
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:subMenueName traits:UIAccessibilityTraitButton]];        
    }
    
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:[NSString stringWithFormat:@"%@ (OP)", currentServer] traits:UIAccessibilityTraitButton]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:[NSString stringWithFormat:@"Panels for %@", currentServer] traits:UIAccessibilityTraitButton]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"TSM Instances" traits:UIAccessibilityTraitButton]];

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

+ (NSArray *)stepsToOpenActionSheet {
    NSMutableArray *steps = [NSMutableArray array];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Action" traits:UIAccessibilityTraitButton]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Choose Action"]];
    return steps;
}

+ (NSArray *)stepsToCloseActionSheet {
    NSMutableArray *steps = [NSMutableArray array];
    if (Common.isIPad) {
        [steps addObject:[KIFTestStep stepToDismissPopover]];
    } else {
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Cancel" traits:UIAccessibilityTraitButton]];
    }
    
    return steps;
}

+ (NSArray *)stepsToClosePopOver {
    NSMutableArray *steps = [NSMutableArray array];
    if (Common.isIPad) {
        [steps addObject:[KIFTestStep stepToDismissPopover]];
    } else {
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Done" traits:UIAccessibilityTraitButton]];
    }

    return steps;
}

+ (NSArray *)stepsToOpenActionPropertiesForAction:(NSString *)actionName {
    NSMutableArray *steps = [NSMutableArray array];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:actionName traits:UIAccessibilityTraitButton]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:actionName traits:UIAccessibilityTraitStaticText]];
    return steps;
}

+ (NSArray *)stepsToEnsureListForOperationItemMenue:(NSString *)menueName withServer:(NSString *)serverId {
    return [KIFTestStep stepsToEnsureListForOperationItemWithMenue:menueName withSubMenueName:nil withServer:serverId];
}

+ (NSArray *)stepsToEnsureListForOperationItemWithMenue:(NSString *)menueName withSubMenueName:(NSString *)subMenueName
                                             withServer:(NSString *)serverId {
    
    NSMutableArray *steps = [NSMutableArray array];
    
    // choose server
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:serverId]];
    
    // choose Operational Panel
    [steps addObjectsFromArray:[KIFTestStep stepsToEnsureOperationalPanel]];
    
    // choose Menue
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:menueName]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:menueName]];
    // choose SubMenue
    if (subMenueName) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:subMenueName]];
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:subMenueName]];
    }
    
    // no action for stgPool volumes for now (development). Not sure, if we use the whole submenue stuff...
    if (![Common string:menueName isEqualToString:@"StoragePool Volumes"]) {
        [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Action" traits:UIAccessibilityTraitButton]];
    }

    
    return steps;
}


+ (id)stepToCancelParameterEditing {
    return [KIFTestStep stepToTapViewWithAccessibilityLabel:@"Cancel parameter editing" traits:UIAccessibilityTraitButton];
}

+ (NSArray *)stepsToExecuteActionWithParameter {
    NSMutableArray *steps = [NSMutableArray array];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Execute action" traits:UIAccessibilityTraitButton]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Execute Command?"]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Ok" traits:UIAccessibilityTraitButton]];
    return steps;
}

+ (NSArray *)stepsToDoneActionParameterValue {
    NSMutableArray *steps = [NSMutableArray array];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Done editing parameter values" traits:UIAccessibilityTraitButton]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Command to be executed"]];
    return steps;
}

+ (NSArray *)stepsToCancelActionParameterValue {
    NSMutableArray *steps = [NSMutableArray array];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Cancel editing parameter values" traits:UIAccessibilityTraitButton]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:@"Command to be executed"]];
    return steps;
}

+ (NSArray *)stepsToChangeListValueForParameter:(NSString *)parameterName withValue:(NSString *)value {
    return [KIFTestStep stepsToChangeListValueForParameter:parameterName withValue:value andDone:YES];
}

+ (NSArray *)stepsToChangeListValueForParameter:(NSString *)parameterName withValue:(NSString *)value andDone:(BOOL)done {
    NSMutableArray *steps = [NSMutableArray array];
    // tap on the parameter
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:parameterName]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:parameterName]];
    
    // change the parameter value in the list
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:value]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:value]];
    
    // tap on done
    if (done) {
        [steps addObjectsFromArray:[KIFTestStep stepsToDoneActionParameterValue]];
    }
    
    return steps;
}

+ (NSArray *)stepsToSortOperationItemListByColumn:(NSString *)column withDirection:(SortDirection)sortDirection {
    NSMutableArray *steps = [NSMutableArray array];
    
    NSString *sortDirectionLabel = @"Sort direction";
    
    // tap to get the sort view from the top
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Sort" traits:UIAccessibilityTraitButton]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:sortDirectionLabel]];
    
    // change direction
    KIFTestStep *directionStep = [KIFTestStep stepWithDescription:@"Change sort direction" executionBlock:^(KIFTestStep *step, NSError **error) {

        SortDirection directionValue = [Common sortDirectionForText:[TestHelper accessabilityElementValueForLabel:sortDirectionLabel]];
        
        if ((sortDirection == SortDirectionAscending
            && directionValue == SortDirectionDescending)
            ||
            (sortDirection == SortDirectionDescending
             && directionValue == SortDirectionAscending)
            )
        {
            // change sort direction
            [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:sortDirectionLabel traits:UIAccessibilityTraitButton]];
            // check
            [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:sortDirectionLabel value:[Common textForSortDirection:sortDirection] traits:UIAccessibilityTraitButton]];
        }
        
        return KIFTestStepResultSuccess;
    }];
    
    [steps addObject:directionStep];

    // sort by column
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Sort by column" traits:UIAccessibilityTraitButton]];
    [steps addObject:[KIFTestStep stepToWaitForViewWithAccessibilityLabel:column]];
    [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:column traits:UIAccessibilityTraitButton]];
    
    if (Common.isIPad) {
        // dismiss sort popover
        [steps addObject:[KIFTestStep stepToDismissPopover]];
    } else {
        // dismiss sort view
        [steps addObject:[KIFTestStep stepToTapViewWithAccessibilityLabel:@"Sort" traits:UIAccessibilityTraitButton]];
    }
    
    return steps;
}

+ (id)stepToTestNotNilAndNotEmpty:(id)value {
    return [self stepWithDescription:@"Verify value is not nil and not empty." executionBlock:^(KIFTestStep *step, NSError **error) {
        if (value != nil
            && ([value respondsToSelector:@selector(length)] && [value length] > 0)
            && ([value respondsToSelector:@selector(count)] && [value count] > 0) ){
            return KIFTestStepResultSuccess;
        }
        KIFTestCondition(NO, error, @"Test failed. Value is nil or empty.");
    }];
}

+ (id)descriptionStepWithText:(NSString *)description {
    KIFTestStep *descriptionStep = [KIFTestStep stepThatSucceeds];
    descriptionStep.description = [NSString stringWithFormat:@"DESCRIPTION STEP: %@", description];
    return descriptionStep;
}

@end
