//
//  OperationItemAction.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "BaseOperationItem.h"
#import "Capability.h"

@implementation OperationItemAction

+ (NSMutableArray *)actionTitlesForSelectedItem:(NSArray *)selectedItems andPossibleActions:(NSArray *)actions andCapabilityList:(NSArray *)capabilities {
    NSMutableArray *actionTitles = [[NSMutableArray alloc] init];
    // filter capabilities
    for (OperationItemAction *action in actions) {
        BOOL addAction = NO;
        if (!action.isHidden) {
            // find actionIdentifier
            if ([Common isValidOperationIdentifier:action.identifier
                                           forPart:CapabilityPartAction
                                 inIdentifiersList:capabilities]) {
                addAction = YES;
            }
        }
        if (addAction) {
            [actionTitles addObject:[NSString stringWithFormat:action.title, selectedItems.count]];
        }
    }
    
    return actionTitles;
}

- (id)initWithName:(NSString *)name title:(NSString *)title operationItems:(NSArray *)operationItems andIdentifier:(NSInteger)indentifier {
    self = [super init];
    if (self) {
        _name = name;
        _title = title;
        _operationItems = operationItems;
        _identifier = indentifier;
        _hidden = NO;
        _updateAction = NO;
        _createAction = NO;
        _deleteAction = NO;
        _maxOperationItems = NSNotFound;
        _refreshList = NO;
        _refreshSelected = NO;
    }
    
    return self;
}

#pragma mark NSCopying protocoll
- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setParameterGroups:[[NSMutableArray alloc] initWithArray:self.parameterGroups copyItems:YES]];
        // No deep copy, we only need the reference?
        [copy setOperationItems:self.operationItems];
        
        // Set primitives
        [copy setIdentifier:self.identifier];
        [copy setName:self.name];
        [copy setTitle:self.title];
        [copy setAvailableVersionRange:self.availableVersionRange];
        [copy setHidden:self.hidden];
        [copy setCustomPopUpController:self.customPopUpController];
        [copy setUpdateAction:self.updateAction];
        [copy setCreateAction:self.createAction];
        [copy setDeleteAction:self.deleteAction];
        [copy setMaxOperationItems:self.maxOperationItems];
        [copy setRefreshList:self.shouldRefreshList];
        [copy setRefreshSelected:self.refreshSelected];
        
        // re-set the Pointer for children
        for (OperationItemActionParameterGroup *group in ((OperationItemAction*)copy).parameterGroups) {
            group.operationItemAction = copy;
        }
    }
    return copy;
}

- (NSString *)executionCommand {
    return [self.executionCommands objectAtIndex:0];
}

- (NSArray *)executionCommands {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    // check, if we have a different set of commands from operationItem
    if (self.operationItems.count) {
        BOOL returnResult = NO;
        for (BaseOperationItem *operationItem in self.operationItems) {
            NSArray *customExecutionCommands = [operationItem customExecutionCommandsForAction:self];
            if (customExecutionCommands != nil) {
                returnResult = YES;
                [result addObjectsFromArray:customExecutionCommands];
            }
        }
        
        // we're done here, because the operationItem build all commands self
        if (returnResult) {
            if (!result.count) {
                [result addObject:@""];
            }
            return result;
        }
    }
    
    NSMutableArray *parameterCommandsArray = [[NSMutableArray alloc] init];
    for (OperationItemActionParameterGroup *group in self.visibleParameterGroups) {
        for (OperationItemActionParameter *parameter in group.visibleParameters) {
            NSString *command = parameter.executionCommand;
            if (command) {
                [parameterCommandsArray addObject:command];
            }
        }
    }
    
    if (self.isUpdateAction && parameterCommandsArray.count == 0) {
        [result addObject:@""];
        return result;
    }

    // check if we have to repeat the command for every operation item
    // maxOperationItem == -1 means this is an operationItem independent action!
    if (self.operationItems.count && self.maxOperationItems != -1) {
        for (BaseOperationItem *operationItem in self.operationItems) {
            [result addObject:[self commandForOperationItem:operationItem andParameterCommandsArray:parameterCommandsArray]];
        }
    } else {
        [result addObject:[self commandForOperationItem:nil andParameterCommandsArray:parameterCommandsArray]];
    }

    return result;
}


- (NSString *)commandForOperationItem:(BaseOperationItem *)operationItem
           andParameterCommandsArray:(NSMutableArray *)parameterCommandsArray {

    NSString *parameterValuesString;

    // ask operationItem for Command additions
    if (operationItem) {
        NSString *addParam = [operationItem additionalParameterValuesForAction:self];
        if (addParam) {
            [parameterCommandsArray addObject:addParam];
        }
    }
    
    parameterValuesString = [parameterCommandsArray componentsJoinedByString:@" "];
    
    // ask operationItem for Command context
    NSString *contextString;
    if (operationItem) {
        contextString = [operationItem contextStringForAction:self];
    }
    
    NSString *command = [NSString stringWithFormat:@"%@%@%@", self.name,
                        ((contextString.length) ? [@" " stringByAppendingString:contextString] : @""),
                        ((parameterValuesString.length) ? [@" " stringByAppendingString:parameterValuesString] : @"")];

    return [command stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
}

- (BOOL)isValidForExecution {
    BOOL isValid = YES;
    for (OperationItemActionParameterGroup *group in self.parameterGroups) {
        for (OperationItemActionParameter *param in group.parameters) {
            isValid &= param.validParameterValue;
        }
    }
    
    isValid &= self.executionCommand.length > 0;
    
    return isValid;
}

- (BOOL)isParameterless {
    return ((![self visibleParameterGroups]) 
            || ([[self visibleParameterGroups] count] == 0));
}

- (OperationItemActionParameter *)operationItemActionParameterAtIndexPath:(NSIndexPath *)indexPath {
    return [[[self.visibleParameterGroups objectAtIndex:indexPath.section] visibleParameters] objectAtIndex:indexPath.row];
}

- (BOOL)shouldRefreshList {
    if (!_refreshList) {
        _refreshList = self.isCreateAction || self.isDeleteAction;
    }
    return _refreshList;
}

- (BOOL)shouldRefreshSelected {
    if (!_refreshSelected) {
        _refreshSelected = self.updateAction;
    }
    _refreshSelected &= (self.operationItems.count > 0);
    
    return _refreshSelected;
}


- (int)maxOperationItems {
    if (_maxOperationItems == NSNotFound) {
        if (self.isCreateAction) {
            _maxOperationItems = 0;
        }
        
        if (self.isUpdateAction) {
            _maxOperationItems = 1;
        }
    }
    
    return _maxOperationItems;
}

- (NSUInteger)numberOfParametersInGroupAtIndex:(NSUInteger)index {
    return [[[self.visibleParameterGroups objectAtIndex:index] visibleParameters] count];
}

- (OperationItemActionParameter *)operationItemActionParameterForName:(NSString *)name {
    for (OperationItemActionParameterGroup *group in self.parameterGroups) {
        for (OperationItemActionParameter *param in group.parameters) {
            if ([Common string:param.name isEqualToString:name]) {
                return param;
            }
        }
    }
    return nil;
}

- (void)cleanValuesForParameters{
    for (OperationItemActionParameterGroup *group in self.visibleParameterGroups) {
        for (OperationItemActionParameter *param in group.visibleParameters) {
            [param cleanValues];
        }
    }
}

- (void)saveChoosenParameterValuesAsUserDefault {
    // update actions always use the "live" values from the operation item
    // create actions don't have defaults to save
    if (self.isUpdateAction || self.isCreateAction) {
        return;
    }
    
    for (OperationItemActionParameterGroup *group in self.visibleParameterGroups) {
        for (OperationItemActionParameter *param in group.visibleParameters) {
            [param saveAsUserDefault];
        }
    }
}

- (NSMutableArray *)visibleParameterGroups {
// only groups with at least one visible parameter
    NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemActionParameterGroup *group = evaluatedObject;
        if (group.visibleParameters.count > 0) {
            return YES;
        }
        
        return NO;
    }];
    return [[_parameterGroups filteredArrayUsingPredicate:predicate] mutableCopy];
}


@end
