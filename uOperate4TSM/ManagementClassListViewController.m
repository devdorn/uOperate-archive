//
//  ManagementClassListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ManagementClassListViewController.h"
#import "ManagementClass.h"

@implementation ManagementClassListViewController

- (id)initWithPolicySet:(PolicySet *)policySet {
    self = [super init];
    if (self) {
        self.currentPolicySet = policySet;
        self.currentServer = policySet.server;
        self.sourceItemClass = [ManagementClass class];
        self.title =
        [NSString stringWithFormat:@"%@ (%@)",[Common localizedString:@"ManagementClasses"
                                               withLocalisationPrefix:@"ManagementClassListViewController"], policySet.setName];
        
        [self initSortView];
    }
    return self;
}


- (RequestFilter *)requestFilter {
    NSString *key = @"domainName";
    RequestFilter *newfilter = [[super requestFilter] copy];
    if (![newfilter.filter objectForKey:key]) {
        [newfilter.filter setObject:@[self.currentPolicySet.domainName] forKey:key];
    }
    
    key = @"setName";
    
    if (![newfilter.filter objectForKey:key]) {
        [newfilter.filter setObject:@[self.currentPolicySet.setName] forKey:key];
    }
    
    return newfilter;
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
    
    ManagementClass *managementClass = [[self sourceItems] objectAtIndex:[indexPath row]];
    managementClass.policySet = self.currentPolicySet;
    
    cell.accessibilityLabel = managementClass.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:managementClass staticValue:nil];
    
    [[cell headlineLabel]setText:managementClass.className];
    [[cell subline1Label]setText:managementClass.managementClassDescription];
    [[cell subline2Label]setText:managementClass.defaultManagementClass];
    
    if ([[self selectedItems] containsObject:managementClass]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
