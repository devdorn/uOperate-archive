//
//  PolicySetListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "PolicySetListViewController.h"
#import "PolicySet.h"

@implementation PolicySetListViewController

- (id)initWithDomain:(Domain *)domain {
    self = [super init];
    if (self) {
        self.currentDomain = domain;
        self.currentServer = domain.server;
        self.sourceItemClass = [PolicySet class];
        self.title =
        [NSString stringWithFormat:@"%@ (%@)",[Common localizedString:@"PolicySets"
                                               withLocalisationPrefix:@"PolicySetListViewController"], domain.domainName];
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
        NSString *command = [NSString stringWithFormat:action.executionCommand, self.currentDomain.domainName];
        [result addObject:command];
    }
    
    return result;
}

#pragma mark - Overrides
- (void)postCommands:(NSArray *)commands withBlock:(void (^)(id, NSError *))block {
    // we have to add the domain name to every command
    NSMutableArray *newCommands = [[NSMutableArray alloc] init];
    for (NSString *commandString in commands) {
        [newCommands addObject:[NSString stringWithFormat:commandString, self.currentDomain.domainName]];
    }
    
    [super postCommands:newCommands withBlock:block];
}

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return [self.sourceItems count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *superCell = [super tableView:tableView cellForRowAtIndexPath:indexPath];
    if (superCell) {
        return superCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    PolicySet *policySet = [[self sourceItems] objectAtIndex:[indexPath row]];
    policySet.domain = self.currentDomain;
    
    cell.accessibilityLabel = policySet.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:policySet staticValue:nil];
    
    [[cell headlineLabel]setText:policySet.setName];
    [[cell subline1Label]setText:policySet.policySetDescription];
    [[cell subline2Label]setText:policySet.defaultManagementClass];
    
    [[cell subline2Label]setText:[Common localizedBoolean:policySet.isActive]];
    
    if ([[self selectedItems] containsObject:policySet]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}
@end
