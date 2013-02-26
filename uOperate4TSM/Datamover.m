//
//  Datamover.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Datamover.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation Datamover

- (void)setMoverName:(NSString *)moverName {
    _moverName = moverName;
    self.title = moverName;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    return [Common stringWithSpacesQuoted:self.moverName];
}

- (NSString *)additionalParameterValuesForAction:(OperationItemAction *)operationItemAction {
    NSString *result = nil;
    
    switch (operationItemAction.identifier) {
        case 10301:{
            //online
            result = @"ONLine=Yes";
            break;
        }
        case 10302:{
            //offline
            result = @"ONLine=No";
            break;
        }
    }
    
    return result;
}

- (OperationItemType)operationItemType {
    return [Datamover operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Mover Name" andValue:self.moverName],
                              [[KeyLabelValue alloc]initWithLabel:@"Type" andValue:self.moverType],
                              [[KeyLabelValue alloc]initWithLabel:@"IP Address" andValue:self.hLAddress],
                              [[KeyLabelValue alloc]initWithLabel:@"TCP/IP Port Number" andValue:self.lLAddress],
                              [[KeyLabelValue alloc]initWithLabel:@"User Name" andValue:self.userName],
                              [[KeyLabelValue alloc]initWithLabel:@"Storage Pool Data Format" andValue:self.dataFormat],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Online" andValue:self.online],
                              nil];
    return result;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"moverName" andLabel:@"Mover Name"],
                              [[KeyLabelValue alloc] initWithKey:@"moverType" andLabel:@"Type"],
                              [[KeyLabelValue alloc] initWithKey:@"hLAddress" andLabel:@"IP Address"],
                              [[KeyLabelValue alloc] initWithKey:@"lLAddress" andLabel:@"TCP/IP Port Number"],
                              [[KeyLabelValue alloc] initWithKey:@"online" andLabel:@"Online"],
                              nil];
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"moverName"
                                                                    ascending:sortAscending];
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    // ignore baseDisciptor in current sort request
    if (![key isEqual: @"moverName"]) {
        [result addObject:currentDescriptor];
    }
    
    [result addObject:baseDescriptor1];
    
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    //    XLog();
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:Datamover.operationItemTypeForClass
                                                                                     andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // "UPDate DATAMover" only, if only one item is selected
    OperationItemAction *updateDatamover = [OperationItemActionsReader operationItemActionForName:@"UPDate DATAMover"
                                                                                             inArray:result];
    updateDatamover.hidden = (operationItems.count > 1);
    
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isHidden == NO"]];
    
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeDatamover;
}

@end
