//
//  ServerScript.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerScript.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"
#import "ServerScriptCommand.h"

@implementation ServerScript

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeServerScript;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"scriptName" andLabel:@"Name"], nil];

    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    if (operationItems.count != 1) {
        return nil;
    }
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:ServerScript.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return self.scriptName;
}

- (OperationItemType)operationItemType {
    return [ServerScript operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Name" andValue:self.scriptName],
                              [[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.scriptDescription],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Profil" andValue:self.profile],
                              nil];
    
    for (ServerScriptCommand *cmd in self.serverScriptCommands) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:[NSString stringWithFormat:@"%d", cmd.lineNumber] andValue:cmd.command]];
    }
    
    return result;
}

@end
