//
//  Path.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Path.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"

@implementation Path

- (NSString *)title {
    return [NSString stringWithFormat:@"%@ %@", self.sourceName, self.destinationName];
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    return [NSString stringWithFormat:@"%@ %@ SRCType=%@ DESTType=%@",
            [Common stringWithSpacesQuoted:self.sourceName],
            [Common stringWithSpacesQuoted:self.destinationName],
            self.sourceType,
            self.destionationType];
}


- (NSString *)additionalParameterValuesForAction:(OperationItemAction *)operationItemAction {
    NSString *result = nil;
    
    switch (operationItemAction.identifier) {
        case 10401:{
            //online
            result = @"ONLine=Yes";
            break;
        }
        case 10402:{
            //offline
            result = @"ONLine=No";
            break;
        }
    }
    
    return result;
}

- (OperationItemType)operationItemType {
    return [Path operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Source Name" andValue:self.sourceName],
                              [[KeyLabelValue alloc]initWithLabel:@"Source Type" andValue:self.sourceType],
                              [[KeyLabelValue alloc]initWithLabel:@"Destination Name" andValue:self.destinationName],
                              [[KeyLabelValue alloc]initWithLabel:@"Destination Type" andValue:self.destionationType],
                              [[KeyLabelValue alloc]initWithLabel:@"Library Name" andValue:self.libraryName],
                              [[KeyLabelValue alloc]initWithLabel:@"Node Name" andValue:self.nodeName],
                              [[KeyLabelValue alloc]initWithLabel:@"Device" andValue:self.device],
                              [[KeyLabelValue alloc]initWithLabel:@"External Manager" andValue:self.externalManager],
                              [[KeyLabelValue alloc]initWithLabel:@"LUN" andValue:self.lun],
                              [[KeyLabelValue alloc]initWithLabel:@"Initiator Id" andValue:[NSNumber numberWithInt:self.initiatorId]],
                              [[KeyLabelValue alloc]initWithLabel:@"Directory" andValue:self.directory],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Online" andValue:self.online],
                              nil];
    return result;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"sourceName" andLabel:@"Source Name"],
                              [[KeyLabelValue alloc] initWithKey:@"sourceType" andLabel:@"Source Type"],
                              [[KeyLabelValue alloc] initWithKey:@"destinationName" andLabel:@"Destination Name"],
                              [[KeyLabelValue alloc] initWithKey:@"destionationType" andLabel:@"Destination Type"],
                              [[KeyLabelValue alloc] initWithKey:@"libraryName" andLabel:@"Library Name"],
                              [[KeyLabelValue alloc] initWithKey:@"device" andLabel:@"Device"],
                              [[KeyLabelValue alloc] initWithKey:@"online" andLabel:@"Online"],
                              nil];
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"sourceName"
                                                                    ascending:sortAscending];
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    // ignore baseDisciptor in current sort request
    if (![key isEqual: @"sourceName"]) {
        [result addObject:currentDescriptor];
    }
    
    [result addObject:baseDescriptor1];
    
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    //    XLog();
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:Path.operationItemTypeForClass
                                                                                     andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // "UPDate PATH" only, if only one item is selected
    OperationItemAction *updatePathAction = [OperationItemActionsReader operationItemActionForName:@"UPDate PATH"
                                                                                          inArray:result];
    updatePathAction.hidden = (operationItems.count > 1);
    
    
    if (operationItems.count == 1) {
        Path *currentItem = (Path *) [operationItems objectAtIndex:0];

        if (![Common string:currentItem.destionationType isEqualToString:@"DRive"]) {
            OperationItemActionParameter *param = [updatePathAction operationItemActionParameterForName:@"LIBRary"];
            param.hidden = YES;
            
            param = [updatePathAction operationItemActionParameterForName:@"DIRectory"];
            param.hidden = YES;
        }
        
        if (![Common string:currentItem.destionationType isEqualToString:@"LIBRary"]) {
            OperationItemActionParameter *param = [updatePathAction operationItemActionParameterForName:@"EXTERNALManager"];
            param.hidden = YES;
        }
    }
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isHidden == NO"]];
    
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypePath;
}

@end
