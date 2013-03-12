//
//  AdminSchedule.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "AdminSchedule.h"

@implementation AdminSchedule

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeAdminSchedule;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:AdminSchedule.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    OperationItemAction *defineAction = [OperationItemActionsReader operationItemActionForName:@"DEFine SCHedule"                                                                                                    inArray:result];
    
    OperationItemAction *updateAction = [OperationItemActionsReader operationItemActionForName:@"UPDate SCHedule"                                                                                                    inArray:result];

    OperationItemAction *copyAction = [OperationItemActionsReader operationItemActionForName:@"COPy SCHedule"                                                                                                    inArray:result];
    
    if (operationItems.count == 0) {
        //
        // only "Define" - Action!
        //
        [OperationItemActionsReader hideOperationItemActions:result exceptName:defineAction.name];
    } else {
        defineAction.hidden = YES;
    }

    updateAction.hidden = (operationItems.count != 1);
    copyAction.hidden = (operationItems.count != 1);
    
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (OperationItemType)operationItemType {
    return [AdminSchedule operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[super labelValueListFromObject] mutableCopy];
    
    [result insertObject:[[KeyLabelValue alloc]initWithLabel:@"Command" andValue:self.command] atIndex:2];
    [result insertObject:[[KeyLabelValue alloc]initWithLabel:@"Active?" andValue:self.active] atIndex:12];

    return result;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    if (operationItemAction.identifier != 40101) { // define
        return self.scheduleName;
    }
    
    return nil;
}

@end
