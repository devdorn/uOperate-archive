//
//  PolicySet.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "PolicySet.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation PolicySet

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypePolicySet;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"setName" andLabel:@"Name"],
                              [[KeyLabelValue alloc] initWithKey:@"defaultManagementClass" andLabel:@"Default Mgmt Class Name"],
                              nil];
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:PolicySet.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    OperationItemAction *copyAction = [OperationItemActionsReader operationItemActionForIdentifier:50204                                                                                                    inArray:result];
    
    if (operationItems.count > 0) {
        // check, if "the active" PolicySet is selected
        NSArray *activeItems = [operationItems filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isActive == YES"]];
        
        if (activeItems.count == 1) {
            [OperationItemActionsReader hideOperationItemActions:result exceptName:copyAction.name];
            // now we only have the copy option. Check if we have the only one selection
            copyAction.hidden = (operationItems.count != 1);
        }
    }
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}


+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    NSSortDescriptor *baseDescriptor = [[NSSortDescriptor alloc] initWithKey:@"isActive"
                                                                   ascending:NO];
    
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];

    [result addObject:baseDescriptor];
    [result addObject:currentDescriptor];
    
    return result;
}

- (NSString *)title {
    return self.setName;
}


- (BOOL)isActive {
    return [Common string:self.setName isEqualToString:@"ACTIVE"];
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    NSString *result = nil;
    // not define
    if (operationItemAction.identifier != 50201) {
        result = self.setName;
    }
    
    return result;
}

- (OperationItemType)operationItemType {
    return [PolicySet operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Policy Domain Name" andValue:self.domainName],
                              [[KeyLabelValue alloc]initWithLabel:@"Policy Set Name" andValue:self.setName],
                              [[KeyLabelValue alloc]initWithLabel:@"Default Mgmt Class Name" andValue:self.defaultManagementClass],
                              [[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.policySetDescription],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],                              
                              [[KeyLabelValue alloc]initWithLabel:@"Managing profile" andValue:self.profile],
                              nil];
    return result;
}

@end
