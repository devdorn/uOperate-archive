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
    
    // we are working with formattrings in command name, so it's saver to use identifier
    OperationItemAction *defineAction = [OperationItemActionsReader operationItemActionForIdentifier:50201                                                                                                    inArray:result];
    
    OperationItemAction *updateAction = [OperationItemActionsReader operationItemActionForIdentifier:50202                                                                                                    inArray:result];
    
    OperationItemAction *copyAction = [OperationItemActionsReader operationItemActionForIdentifier:50204                                                                                                    inArray:result];
    
    OperationItemAction *deleteAction = [OperationItemActionsReader operationItemActionForIdentifier:50203                                                                                                    inArray:result];
    
    OperationItemAction *validateAction = [OperationItemActionsReader operationItemActionForIdentifier:50205                                                                                                    inArray:result];

    OperationItemAction *activateAction = [OperationItemActionsReader operationItemActionForIdentifier:50206                                                                                                    inArray:result];
    
    if (operationItems.count == 0) {
        //
        // only "Define" - Action!
        //
        [OperationItemActionsReader hideOperationItemActions:result exceptName:defineAction.name];
    } else {
        defineAction.hidden = YES;
    
        // hide actions that need exact one item
        updateAction.hidden = (operationItems.count != 1);
        copyAction.hidden = (operationItems.count != 1);
        validateAction.hidden = (operationItems.count != 1);
        activateAction.hidden = (operationItems.count != 1);
        
        // check, if "the active" PolicySet is selected
        NSArray *activeItems = [operationItems filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isActive == YES"]];
        
        if (activeItems.count == 1) {
            updateAction.hidden = YES;
            copyAction.hidden = (operationItems.count != 1);
            validateAction.hidden = YES;
            activateAction.hidden = YES;
            deleteAction.hidden = YES;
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
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Managing profile" andValue:self.profile],
                              nil];
    return result;
}

@end
