//
//  Domain.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "Domain.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation Domain

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeDomain;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"domainName" andLabel:@"Name"],
                              [[KeyLabelValue alloc] initWithKey:@"domainDescription" andLabel:@"Description"],
                              nil];
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:Domain.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    OperationItemAction *defineAction = [OperationItemActionsReader operationItemActionForName:@"DEFine DOmain"                                                                                                    inArray:result];
    
    OperationItemAction *updateAction = [OperationItemActionsReader operationItemActionForName:@"UPDate DOmain"                                                                                                    inArray:result];
    
    OperationItemAction *copyAction = [OperationItemActionsReader operationItemActionForName:@"COPy DOmain"                                                                                                    inArray:result];
    
    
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

- (NSString *)title {
    return self.domainName;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    NSString *result = nil;
    // not define
    if (operationItemAction.identifier != 50101) {
        result = self.domainName;
    }
    
    return result;
}

- (OperationItemType)operationItemType {
    return [Domain operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Policy Domain Name" andValue:self.domainName],
                              [[KeyLabelValue alloc]initWithLabel:@"Activated Policy Set" andValue:self.activatedPolicySet],
                              [[KeyLabelValue alloc]initWithLabel:@"Activation Date/Time" andValue:self.activateDate],
                              [[KeyLabelValue alloc]initWithLabel:@"Activated Default Mgmt Class" andValue:self.defaultMgmtClass],
                              [[KeyLabelValue alloc]initWithLabel:@"Number of Registered Nodes" andValue:[NSNumber numberWithInt:self.numNodes]],
                              [[KeyLabelValue alloc]initWithLabel:@"Backup Retention" andValue:[NSNumber numberWithInt:self.backupRetention]],
                              [[KeyLabelValue alloc]initWithLabel:@"Archive Retention" andValue:[NSNumber numberWithInt:self.archiveRetention]],
                              [[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.domainDescription],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Managing profile" andValue:self.profile],
                              [[KeyLabelValue alloc]initWithLabel:@"Active Data Pool List" andValue:self.activeStgPools],
                              nil];
    
    return result;
}
@end
