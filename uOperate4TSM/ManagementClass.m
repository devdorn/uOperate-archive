//
//  ManagementClass.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ManagementClass.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation ManagementClass

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeManagementClass;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"className" andLabel:@"Name"],
                              [[KeyLabelValue alloc] initWithKey:@"defaultManagementClass" andLabel:@"Default Management Class"],
                              nil];
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:ManagementClass.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return self.className;
}

- (OperationItemType)operationItemType {
    return [ManagementClass operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    
    // TODO:include ArchiveCpyGoup and BackupCpyGroup!
    
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Policy Domain Name" andValue:self.domainName],
                              [[KeyLabelValue alloc]initWithLabel:@"Policy Set Name" andValue:self.setName],
                              [[KeyLabelValue alloc]initWithLabel:@"Mgmt Class Name" andValue:self.className],
                              [[KeyLabelValue alloc]initWithLabel:@"Default Mgmt Class?" andValue:self.defaultManagementClass],
                              [[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.description],
                              [[KeyLabelValue alloc]initWithLabel:@"Space Mgmt. Technique" andValue:self.spaceManagementTechnique],
                              [[KeyLabelValue alloc]initWithLabel:@"Auto-Migrate on Non-Use" andValue:[NSNumber numberWithInt:self.autoMigrateOnNonUse]],
                              [[KeyLabelValue alloc]initWithLabel:@"Migration Requires Backup?" andValue:self.migrationRequiresBackup],
                              [[KeyLabelValue alloc]initWithLabel:@"Migration Destination" andValue:self.migrationDestination],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Managing profile" andValue:self.profile],
                              nil];
    return result;
}

@end
