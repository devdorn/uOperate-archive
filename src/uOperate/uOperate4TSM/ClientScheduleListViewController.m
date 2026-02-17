//
//  ClientScheduleListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ClientScheduleListViewController.h"
#import "ClientSchedule.h"

@implementation ClientScheduleListViewController

- (id)initWithDomain:(Domain *)domain {
    self = [super init];
    if (self) {
        self.currentDomain = domain;
        self.currentServer = domain.server;
        self.sourceItemClass = [ClientSchedule class];
        self.title =
        [NSString stringWithFormat:@"%@ (%@)",[Common localizedString:@"ClientSchedules"
                                               withLocalisationPrefix:@"ClientScheduleListViewController"], domain.domainName];
        [self initSortView];
    }
    return self;
}

- (RequestFilter *)requestFilter {
    NSString *key = @"domainName";
    RequestFilter *newfilter = [[super requestFilter] copy];
    if (![newfilter.filter objectForKey:key]) {
        [newfilter.filter setObject:@[self.currentDomain.domainName] forKey:key];
    }
    
    return newfilter;
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (NSArray *)customCommandsForOperationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController andOperationItemAction:(OperationItemAction *)action {
    
    // this is for the info view in the ParameterValueController
    // we need to add the current domain name for the define action
    NSMutableArray *result;
    
    result = [[NSMutableArray alloc] init];
    
    for (NSString *cmd in action.executionCommands) {
        NSString *command = [NSString stringWithFormat:action.executionCommand,
                             self.currentDomain.domainName];
        [result addObject:command];
    }
    
    return result;
}

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    
    BOOL result = [super operationItemActionParametersViewController:actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction withChangedParameter:parameter];
    
    // update and define actions
    if(operationItemAction.identifier == 60101
       || operationItemAction.identifier == 60102) {
        OperationItemActionParameter *schedStyle = [operationItemAction operationItemActionParameterForName:@"SCHEDStyle"];
        BOOL enhanced = [Common string:schedStyle.content isEqualToString:@"Enhanced"];
        
        OperationItemActionParameter *monthParam = [operationItemAction operationItemActionParameterForName:@"MONth"];
        OperationItemActionParameter *dayOfMonthParam = [operationItemAction operationItemActionParameterForName:@"DAYOFMonth"];
        
        OperationItemActionParameter *weekOfMonthParam = [operationItemAction operationItemActionParameterForName:@"WEEKofmonth"];
        
        monthParam.hidden = !enhanced;
        dayOfMonthParam.hidden = !enhanced;
        weekOfMonthParam.hidden = !enhanced;
        
        if (!enhanced) {
            monthParam.parameterValue = nil;
            dayOfMonthParam.parameterValue = nil;
            weekOfMonthParam.parameterValue = nil;
        } else {
            // validation weekOfMonth in enhanced mode
            OperationItemActionParameter *dayOfweek = [operationItemAction operationItemActionParameterForName:@"DAYofweek"];
            weekOfMonthParam.validParameterValue = YES;
            if ([Common string:dayOfweek.content isEqualToString:@"WEEKDay"]
                || [Common string:dayOfweek.content isEqualToString:@"WEEKEnd"]) {
                weekOfMonthParam.validParameterValue = ([Common string:weekOfMonthParam.content isEqualToString:@"FIrst"]
                                                        || [Common string:weekOfMonthParam.content isEqualToString:@"Last"]);
            }
        }
        
        // filter values dependent on Action=Archive/Backup
        OperationItemActionParameter *actionParam = [operationItemAction operationItemActionParameterForName:@"ACTion"];
        OperationItemActionParameter *subActionParam = [operationItemAction operationItemActionParameterForName:@"SUBACTion"];
        
        if ([Common string:actionParam.content isEqualToString:@"Archive"] ||
            [Common string:actionParam.content isEqualToString:@"Backup"]) {
            subActionParam.hidden = NO;
        
            NSPredicate *actionPredicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
                OperationItemActionParameterValue *val = evaluatedObject;
                
                if ([Common string:actionParam.content isEqualToString:@"Archive"]) {
                    // remove parameter values "", SYSTEMState, VM
                    if ([Common string:val.content isEqualToString:@"\"\""]
                        || [Common string:val.content isEqualToString:@"SYSTEMState"]
                        || [Common string:val.content isEqualToString:@"VM"]) {
                        val.hidden = YES;
                    }
                } else {
                     val.hidden = NO;
                }
                return YES;
            }];
            
             [subActionParam.possibleValues filterUsingPredicate:actionPredicate];
        } else {
            subActionParam.hidden = YES;
        }
        
        BOOL hasOptionalParameter = NO;
        
        // at least on optional parameter must be set
        for (OperationItemActionParameterGroup *g in operationItemAction.parameterGroups) {
            for (OperationItemActionParameter *p in g.parameters) {
                if (!p.isRequired) {
                    if (p.content) {
                        hasOptionalParameter = YES;
                    }
                }
            }
        }
        if (!hasOptionalParameter) {
            result = NO;
        }
    }
    
    return result;
}

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController needsDataForOperationItemActionParameter:(OperationItemActionParameter *)parameter
                                          withBlock:(void (^)(id data, NSError * error))block {
    
    if ([Common string:parameter.dataSourceKey isEqualToString:kDataSourceKeyDomainList]) {
        [[OperationsStore sharedStore] loadOperationItemsForServer:self.currentServer
                                              withOperationItemTyp:OperationItemTypeDomain
                                                 withRequestFilter:nil
                                             withRequestIdentifier:self
                                                          andBlock:^(id data, NSUInteger recordCount, NSUInteger maxFilteredRecordCount, NSError *error)
         {
             if (!error) {
                 block(data, error);
             }
         }];
    } else {
        block(nil, [self errorForWrongDataSourceKey:parameter.dataSourceKey]);
    }
}


#pragma mark - Overrides
- (void)postCommands:(NSArray *)commands withBlock:(void (^)(id, NSError *))block {
    // we have to add the domain name to every command
    NSMutableArray *newCommands = [[NSMutableArray alloc] init];
    for (NSString *commandString in commands) {
        NSString *command = [NSString stringWithFormat:commandString,
                             self.currentDomain.domainName];

        // hack for copy! NO Type for copy
        if ([command hasPrefix:@"COPy"]) {
            [newCommands addObject:command];
        } else {
            [newCommands addObject:[command stringByAppendingString:@" Type=Client"]];
        }
    }
    
    [super postCommands:newCommands withBlock:block];
}

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return self.sourceItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *superCell = [super tableView:tableView cellForRowAtIndexPath:indexPath];
    if (superCell) {
        return superCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    ClientSchedule *schedule = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = schedule.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:schedule staticValue:nil];
    
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:
                                     schedule.scheduleName,
                                     schedule.scheduleDescription, nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:
                                     schedule.action,
                                     schedule.objects,
                                     nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:
                                     schedule.startDateAsString,
                                     schedule.startTimeAsString,
                                     [NSString stringWithFormat:@"Duration: %d", schedule.duration],
                                     [NSString stringWithFormat:@"Period: %d", schedule.period],
                                     schedule.dayOfWeek,
                                     nil];
    
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:schedule]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
