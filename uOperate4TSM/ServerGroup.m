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
    return [result componentsJoinedByString:@","];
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
