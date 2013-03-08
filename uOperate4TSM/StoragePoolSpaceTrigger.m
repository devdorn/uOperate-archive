//
//  StoragePoolSpaceTrigger.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 07.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolSpaceTrigger.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation StoragePoolSpaceTrigger

- (NSString *)title {
    return (self.storagePoolName) ? self.storagePoolName : @"DEFAULT";
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    return @"STG";
}

- (OperationItemType)operationItemType {
    return [StoragePoolSpaceTrigger operationItemTypeForClass];
}

- (NSString *)additionalParameterValuesForAction:(OperationItemAction *)operationItemAction {
    NSString *result = nil;
    
    switch (operationItemAction.identifier) {
        // delete
        case 20303:{
            result = [NSString stringWithFormat:@"STGPOOL=%@", [Common stringWithSpacesQuoted:self.storagePoolName]];;
            break;
        }
    }
    
    return result;
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Full Percentage" andValue:[NSNumber numberWithInt:self.fullPercentage]]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Expansion Percentage" andValue:[NSNumber numberWithInt:self.expansionPercentage]]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Expansion Prefix" andValue:self.expansionPrefix]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"StgPool Name" andValue:self.storagePoolName]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate]];
    [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy]];
    
    return result;
}


#pragma mark - Sort

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"fullPercentage" andLabel:@"Full Percentage"],
                              [[KeyLabelValue alloc] initWithKey:@"expansionPercentage" andLabel:@"Expansion Percentage"],
                              [[KeyLabelValue alloc] initWithKey:@"expansionPrefix" andLabel:@"Expansion Prefix"],
                               [[KeyLabelValue alloc] initWithKey:@"storagePoolName" andLabel:@"StgPool Name"],
                              nil];
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"storagePoolName"
                                                                    ascending:sortAscending];
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    // ignore baseDiscriptor in current sort request
    if (![key isEqual: @"storagePoolName"]) {
        [result addObject:currentDescriptor];
    }
    
    [result addObject:baseDescriptor1];
    
    return result;
    
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:StoragePoolSpaceTrigger.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    OperationItemAction *defineAction = [OperationItemActionsReader operationItemActionForName:@"DEFine SPACETrigger STG"                                                                                                    inArray:result];
    
    
    if (operationItems.count == 0) {
        //
        // only "Define" - Action!
        //
        [OperationItemActionsReader hideOperationItemActions:result exceptName:defineAction.name];

        // TODO: nur DEVCLASS=DISK!
        OperationItemActionParameter *volumeNameParameter = [defineAction operationItemActionParameterForName:@"EXPansionprefix"];
        
    } else {
        defineAction.hidden = YES;
        if (operationItems.count > 1) {
            [OperationItemActionsReader operationItemActionForName:@"UPDate SPACETrigger"                                                                                                    inArray:result].hidden = YES;
        }
        
        StoragePoolSpaceTrigger *firstTrigger = [operationItems objectAtIndex:0];
        // not for recl.Type SNAPlock
        // not for other deviceclasses then "DISK" or "FILE"
        if ([Common string:firstTrigger.reclamationType isEqualToString:@"SNAPlock"]
            ||
            (![Common string:firstTrigger.deviceClassName isEqualToString:@"DISK"]
             && ![Common string:firstTrigger.deviceClassName isEqualToString:@"FILE"])){
                
                [OperationItemActionsReader hideOperationItemActions:result withValues:
                 [NSArray arrayWithObjects:
                  @"DEFine SPACETrigger",
                  @"UPDate SPACETrigger",
                  @"DELete SPACETrigger",
                  nil] forKey:@"name"];
            }
    }

    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeStoragePoolSpaceTrigger;
}

@end
