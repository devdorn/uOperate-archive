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


#pragma mark - OperationItemActionParametersViewControllerDelegate

- (NSArray *)customCommandsForOperationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController andOperationItemAction:(OperationItemAction *)action {

    // this is for the info view in the ParameterValueController
    // we need to add the current domain name / policySet name
    NSMutableArray *result = [[NSMutableArray alloc] init];
    for (NSString *cmd in action.executionCommands) {
        NSString *command = [NSString stringWithFormat:action.executionCommand, self.currentPolicySet.domain.domainName, self.currentPolicySet.setName];
        [result addObject:command];
    }
    
    return result;
}

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController needsDataForOperationItemActionParameter:(OperationItemActionParameter *)parameter
                                          withBlock:(void (^)(id data, NSError * error))block {
    
    if ([Common string:parameter.dataSourceKey isEqualToString:kDataSourceKeyStoragePoolList]) {
        [[OperationsStore sharedStore] loadOperationItemsForServer:self.currentServer
                                              withOperationItemTyp:OperationItemTypeStoragePool
                                                 withRequestFilter:nil
                                             withRequestIdentifier:self
                                                          andBlock:^(id data, NSUInteger recordCount, NSUInteger maxFilteredRecordCount, NSError *error)
         {
             NSMutableArray *filteredData;
             if (!error) {
                 // Filter data depending on current action and parameter (case insensitive ;))
                 int identifier = actionParametersViewController.operationItemAction.identifier;
                 // define / update MGmtclass define/update copygroup archive / backup
                 if (identifier == 50301 || identifier == 50302
                     || identifier == 50308 || identifier == 50309
                     || identifier == 50311 || identifier == 50312) {
                     // primary tpye
                     filteredData = [[Common filterArray:data withKey:@"storagePoolType" hasValue:@"PRimary"] mutableCopy];
                     
                     if ([Common string:parameter.name isEqualToString:@"TOCDestination"]) {
                         // DATAFormat=NATive or DATAFormat=NONblock
                         filteredData =  [[Common filterArray:filteredData withKey:@"storagePoolDataFormat" withOrValues:@[@"NATive", @"NONblock"]] mutableCopy];
                     }
                 }
             }
             block(filteredData, error);
         }];
    } else {
        block(nil, [self errorForWrongDataSourceKey:parameter.dataSourceKey]);
    }
}

#pragma mark - Overrides

- (NSArray *)operationItemActionsForSelectedOperationItems {
    if (self.currentPolicySet.isActive) {
        // no actions on children of "Active" PolicySet!
        return [NSArray array];
    } else {
        return [super operationItemActionsForSelectedOperationItems];
    }
}


- (void)postCommands:(NSArray *)commands withBlock:(void (^)(id, NSError *))block {
    // we have to add the domain and policy set name to every command with defined format string
    // 
    NSMutableArray *newCommands = [[NSMutableArray alloc] init];
    for (NSString *commandString in commands) {
        [newCommands addObject:[NSString stringWithFormat:commandString, self.currentPolicySet.domain.domainName, self.currentPolicySet.setName]];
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
    
    ManagementClass *managementClass = [[self sourceItems] objectAtIndex:[indexPath row]];
    managementClass.policySet = self.currentPolicySet;
    
    cell.accessibilityLabel = managementClass.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:managementClass staticValue:nil];
    
    [[cell headlineLabel]setText:managementClass.className];
    [[cell subline1Label]setText:managementClass.managementClassDescription];
    [[cell subline2Label]setText:[NSString stringWithFormat:@"Default: %@", managementClass.defaultManagementClass]];
    
    if ([[self selectedItems] containsObject:managementClass]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
