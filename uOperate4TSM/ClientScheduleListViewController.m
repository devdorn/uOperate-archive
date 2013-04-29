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

#pragma mark - Overrides
- (void)postCommands:(NSArray *)commands withBlock:(void (^)(id, NSError *))block {
    // we have to add the domain name to every command
    NSMutableArray *newCommands = [[NSMutableArray alloc] init];
    for (NSString *commandString in commands) {
        NSString *command = [NSString stringWithFormat:commandString,
                             self.currentDomain.domainName];
        [newCommands addObject:[command stringByAppendingString:@" Type=Client"]];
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
