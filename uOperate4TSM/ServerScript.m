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
    
    OperationItemAction *defineAction = [OperationItemActionsReader operationItemActionForName:@"DEFine SCRipt"                                                                                                    inArray:result];
    
    OperationItemAction *updateAction = [OperationItemActionsReader operationItemActionForName:@"UPDate SCRipt"                                                                                                    inArray:result];
    
    OperationItemAction *copyAction = [OperationItemActionsReader operationItemActionForName:@"COPy SCRipt"                                                                                                    inArray:result];
    
    OperationItemAction *renameAction = [OperationItemActionsReader operationItemActionForName:@"REName SCRipt"                                                                                                    inArray:result];

    OperationItemAction *runAction = [OperationItemActionsReader operationItemActionForName:@"RUn"                                                                                                    inArray:result];
    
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
    runAction.hidden = (operationItems.count != 1);
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return self.scriptName;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    NSString *result = nil;
    // define
    if (operationItemAction.identifier != 40201) {
        result = self.scriptName;
    }
    
    return result;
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
    
    return result;
}

@end
