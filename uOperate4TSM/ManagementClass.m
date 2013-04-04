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
    
    if (operationItems.count == 1) {
        ManagementClass *mgmntClass = [operationItems objectAtIndex:0];
        OperationItemAction *assignAction = [OperationItemActionsReader operationItemActionForIdentifier:50305
                                                                                                 inArray:result];
        
        // no assign default for if already default
        assignAction.hidden = [Common string:mgmntClass.defaultManagementClass isEqualToString:@"Yes"];


        OperationItemAction *defineArAction = [OperationItemActionsReader operationItemActionForIdentifier:50308
                                                                                                 inArray:result];
        OperationItemAction *updateArAction = [OperationItemActionsReader operationItemActionForIdentifier:50309
                                                                                                   inArray:result];
        OperationItemAction *deleteArAction = [OperationItemActionsReader operationItemActionForIdentifier:50310
                                                                                                   inArray:result];
        
        OperationItemAction *defineBuAction = [OperationItemActionsReader operationItemActionForIdentifier:50311
                                                                                                   inArray:result];
        OperationItemAction *updateBuAction = [OperationItemActionsReader operationItemActionForIdentifier:50312
                                                                                                   inArray:result];
        OperationItemAction *deleteBuAction = [OperationItemActionsReader operationItemActionForIdentifier:50313
                                                                                                   inArray:result];
        
        if (mgmntClass.arCopyGroup) {
            defineArAction.hidden = YES;
            updateArAction.hidden = NO;
            deleteArAction.hidden = NO;
        } else {
            defineArAction.hidden = NO;
            updateArAction.hidden = YES;
            deleteArAction.hidden = YES;
        }
        
        if (mgmntClass.buCopyGroup) {
            defineBuAction.hidden = YES;
            updateBuAction.hidden = NO;
            deleteBuAction.hidden = NO;
        } else {
            defineBuAction.hidden = NO;
            updateBuAction.hidden = YES;
            deleteBuAction.hidden = YES;
        }
    }
    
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

- (id)copyGroupOfType:(OperationItemType)type {
    id result = nil;
    
    if (!self.cpyGroups.count) {
        result =  nil;
    } else {
        NSArray *found = [self.cpyGroups filteredArrayUsingPredicate:[NSPredicate
                                                                      predicateWithFormat:@"operationItemType == %d", type]];
        if (found.count == 1) {
            result = [found lastObject];
        }
    }
    
    return  result;
}


- (ArCopyGroup *)updateArCopyGroup {
    ArCopyGroup *result = self.arCopyGroup;
    
    if (!result) {
        result = [[ArCopyGroup alloc]init];
    }
    
    return result;
}


- (ArCopyGroup *)arCopyGroup {
    id result = [self copyGroupOfType:OperationItemTypeArCopyGroup];
    if (result) {
        return (ArCopyGroup *) result;
    }
    return nil;
}

- (BuCopyGroup *)updateBuCopyGroup {
    BuCopyGroup *result = self.buCopyGroup;
    
    if (!result) {
        result = [[BuCopyGroup alloc]init];
    }
    
    return result;
}


- (BuCopyGroup *)buCopyGroup {
    id result = [self copyGroupOfType:OperationItemTypeBuCopyGroup];
    if (result) {
        return (BuCopyGroup *) result;
    }
    return nil;
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Policy Domain Name" andValue:self.domainName],
                              [[KeyLabelValue alloc]initWithLabel:@"Policy Set Name" andValue:self.setName],
                              [[KeyLabelValue alloc]initWithLabel:@"Mgmt Class Name" andValue:self.className],
                              [[KeyLabelValue alloc]initWithLabel:@"Default Mgmt Class?" andValue:self.defaultManagementClass],
                              [[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.managementClassDescription],
                              [[KeyLabelValue alloc]initWithLabel:@"Space Mgmt. Technique" andValue:self.spaceManagementTechnique],
                              [[KeyLabelValue alloc]initWithLabel:@"Auto-Migrate on Non-Use" andValue:[NSNumber numberWithInt:self.autoMigrateOnNonUse]],
                              [[KeyLabelValue alloc]initWithLabel:@"Migration Requires Backup?" andValue:self.migrationRequiresBackup],
                              [[KeyLabelValue alloc]initWithLabel:@"Migration Destination" andValue:self.migrationDestination],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Managing profile" andValue:self.profile],
                              nil];
    
    
    if (self.arCopyGroup) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"--------- ArCopyGroup" andValue:@"---------"]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Retain Version" andValue:self.arCopyGroup.retainVersion]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Copy Serialization" andValue:self.arCopyGroup.serialization]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Copy Destination" andValue:self.arCopyGroup.destination]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.arCopyGroup.lastUpdate]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.arCopyGroup.lastUpdateBy]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Managing profile" andValue:self.arCopyGroup.profile]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Retention Initiation" andValue:self.arCopyGroup.retentionInitiation]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Retain Minimum Days" andValue:[NSNumber numberWithInt:self.arCopyGroup.retainMinimumDays]]];
    }
    
    if (self.buCopyGroup) {
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"--------- BuCopyGroup" andValue:@"---------"]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Versions Data Exists" andValue:self.buCopyGroup.versionsDataExist]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Versions Data Deleted" andValue:self.buCopyGroup.versionsDataDeleted]];        
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Retain Extra Versions" andValue:self.buCopyGroup.retainExtraVersions]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Retain Only Version" andValue:self.buCopyGroup.retainOnlyVersions]]; 
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Copy Mode" andValue:self.buCopyGroup.cpyMode]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Copy Serialization" andValue:self.buCopyGroup.serialization]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Copy Frequency" andValue:[NSNumber numberWithInt:self.buCopyGroup.frequency]]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Copy Destination" andValue:self.buCopyGroup.destination]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"TOC Destination" andValue:self.buCopyGroup.tocDestination]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.buCopyGroup.lastUpdate]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.buCopyGroup.lastUpdateBy]];
        [result addObject:[[KeyLabelValue alloc]initWithLabel:@"Managing profile" andValue:self.buCopyGroup.profile]];

    }
    
    return result;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    NSString *result = nil;
    // not define
    if (operationItemAction.identifier != 50301) {
        result = self.className;
        
        // specials (copygroup and policySet functions)
        switch (operationItemAction.identifier) {
                
            case 50306:
                //ACTivate POlicyset
            case 50307:
                //VAlidate POlicyset
                result = self.policySet.setName;
                break;
                
            case 50308:
                // DEFine COpygroup Archive
            case 50309:
                // UPDate COpygroup Archive
            case 50310:
                // DELete COpygroup Archive
                result = [result stringByAppendingString:@" STANDARD Type=Archive"];
                break;
                
            case 50311:
                // DEFine COpygroup Backup
            case 50312:
                // UPDate COpygroup Backup
            case 50313:
                // DELete COpygroup Backup
                result = [result stringByAppendingString:@" STANDARD Type=Backup"];
                break;
        }
    }
    
    return result;
}

@end
