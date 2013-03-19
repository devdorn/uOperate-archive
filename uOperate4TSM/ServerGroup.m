//
//  ServerGroup.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerGroup.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"
#import "GroupMember.h"

#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"

@implementation ServerGroup

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeServerGroup;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"groupName" andLabel:@"Name"],
                              [[KeyLabelValue alloc] initWithKey:@"lastUpdateBy" andLabel:@"Last Update by"],
                              [[KeyLabelValue alloc] initWithKey:@"lastUpdate" andLabel:@"Last Update"],
                              [[KeyLabelValue alloc] initWithKey:@"profil" andLabel:@"Profil"],
                              nil];
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:ServerGroup.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    OperationItemAction *defineAction = [OperationItemActionsReader operationItemActionForName:@"DEFine SERVERGRoup"                                                                                                    inArray:result];
    
    OperationItemAction *updateAction = [OperationItemActionsReader operationItemActionForName:@"UPDate SERVERGRoup"                                                                                                    inArray:result];
   
    OperationItemAction *copyAction = [OperationItemActionsReader operationItemActionForName:@"COPy SERVERGRoup"                                                                                                    inArray:result];
    
    OperationItemAction *renameAction = [OperationItemActionsReader operationItemActionForName:@"REName SERVERGRoup"                                                                                                    inArray:result];
    
    OperationItemAction *editGrpAction = [OperationItemActionsReader operationItemActionForName:@"Edit GRPMember"                                                                                                    inArray:result];

    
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
    renameAction.hidden = (operationItems.count != 1);
    editGrpAction.hidden = (operationItems.count != 1);
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return self.groupName;
}

- (NSString *)groupMembersAsFormatedString {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    for (GroupMember *member in self.groupMembers) {
        [result addObject:member.memberName];
    }
    return [result componentsJoinedByString:@", "];
}

- (NSString *)groupMembersAsString {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    for (GroupMember *member in self.groupMembers) {
        [result addObject:member.memberName];
    }
    
    if (result.count) {
        return [result componentsJoinedByString:@","];
    } else {
        return nil;
    }
}


- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    NSString *result = nil;
    // not define or edit grpmember
    if (operationItemAction.identifier != 40401
        || operationItemAction.identifier != 40406) {
        result = self.groupName;
    }
    
    return result;
}

- (NSArray *)customExecutionCommandsForAction:(OperationItemAction *)operationItemAction {
    NSMutableArray *result;
    
    // edit 
    if (operationItemAction.identifier == 40406) {
        result = [[NSMutableArray alloc] init];
        
        OperationItemActionParameter *param = [operationItemAction operationItemActionParameterForName:@"member_name"];
         
        NSArray *members;
        
        if (param.hasContent) {
            members = param.parameterValue.operationItemActionParameterValues;
        }
        
        // command is mandatory!
        if (members.count == 0) {
            return result;
        }
        
        /* DELETE */
        NSMutableArray *deleteMembers = [[NSMutableArray alloc] init];
        
        for (GroupMember *m in self.groupMembers) {
            NSInteger idx = [members indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                if ([Common string:m.memberName isEqualToString:((OperationItemActionParameterValue *)obj).content]) {
                    *stop = YES;
                    return YES;
                }
                return NO;
            }];
            
            if (idx == NSNotFound) {
                [deleteMembers addObject:m.memberName];
            }
        }
        
        if (deleteMembers.count > 0) {
            [result addObject:[NSString stringWithFormat:@"DELete GRPMEMber %@ %@",
                               self.groupName,
                               [deleteMembers componentsJoinedByString:@","]]];
        }

        /* DEFINE */
        NSMutableArray *newMembers = [[NSMutableArray alloc] init];
        
        for (OperationItemActionParameterValue *val in members) {
            NSInteger idx = [self.groupMembers indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                if ([Common string:val.content isEqualToString:((GroupMember *)obj).memberName]) {
                    *stop = YES;
                    return YES;
                }
                return NO;
            }];
            
            if (idx == NSNotFound) {
                [newMembers addObject:val.content];
            }
        }
        
        if (newMembers.count > 0) {
            [result addObject:[NSString stringWithFormat:@"DEFine GRPMEMber %@ %@",
                               self.groupName,
                               [newMembers componentsJoinedByString:@","]]];
        }
    }
    
    return result;
}


- (OperationItemType)operationItemType {
    return [ServerGroup operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Name" andValue:self.groupName],
                              [[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.groupDescription],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Profil" andValue:self.profile],
                              [[KeyLabelValue alloc]initWithLabel:@"Member" andValue:self.groupMembersAsFormatedString],
                              nil];
    
    return result;
}

@end
