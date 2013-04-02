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

#pragma mark - Overrides
- (void)postCommands:(NSArray *)commands withBlock:(void (^)(id, NSError *))block {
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
    
    if ([[self selectedItems] containsObject:policySet]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}
@end
