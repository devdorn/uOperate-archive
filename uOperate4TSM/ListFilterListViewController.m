//
//  ListFilterListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ListFilterListViewController.h"
#import "ListFilterProperty.h"

@implementation ListFilterListViewController
@synthesize listFilterPresentationMode = _listFilterPresentationMode;
@synthesize listFilterProperties = _listFilterProperties;
@synthesize currentListFilterProperty = _currentListFilterProperty;

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
    }
    return self;
}

- (id)initWithListFilterProperties:(NSMutableArray *)listFilterProperties andStyle:(UITableViewStyle)style {
    self = [self initWithStyle:style];
    if (self) {
        self.listFilterProperties = listFilterProperties;
        self.listFilterPresentationMode = ListFilterPresentationModeFilterList;
    }
    return self;
}

- (id)initWithListFilterProperties:(NSMutableArray *)listFilterProperties {
    return [self initWithListFilterProperties:listFilterProperties andStyle:UITableViewStylePlain];
}

- (id)initWithListFilterProperty:(ListFilterProperty *)listFilterProperty andStyle:(UITableViewStyle)style {
    self = [self initWithStyle:style];
    if (self) {
        self.currentListFilterProperty = listFilterProperty;
        self.listFilterPresentationMode = ListFilterPresentationModeFilterPossibleValues;
    }
    return self;
}

- (id)initWithListFilterProperty:(ListFilterProperty *)listFilterProperty {
    return [self initWithListFilterProperty:listFilterProperty andStyle:UITableViewStylePlain];
}

#pragma mark - TableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger count = 0;
    if (self.listFilterPresentationMode == ListFilterPresentationModeFilterList) {
        count = [self.listFilterProperties count];
    } else if (self.listFilterPresentationMode == ListFilterPresentationModeFilterPossibleValues) {
        count = [self.currentListFilterProperty.possibleFilterValues count];
    }
    return count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell;
    
    if (self.listFilterPresentationMode == ListFilterPresentationModeFilterList) {
        NSString *filterCellIdentifier = @"FilterCell";
        cell = [tableView dequeueReusableCellWithIdentifier:filterCellIdentifier];
        if (!cell) {
            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:filterCellIdentifier];
            cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        }
        
        ListFilterProperty *listFilterProperty = [self.listFilterProperties objectAtIndex:indexPath.row];
               
        cell.textLabel.text = listFilterProperty.name;
        cell.detailTextLabel.text = listFilterProperty.filterValue;
        
    } else if (self.listFilterPresentationMode == ListFilterPresentationModeFilterPossibleValues) {
        NSString *filterPossibleValuesCellIdentifier = @"FilterPossibleValuesCell";
        cell = [tableView dequeueReusableCellWithIdentifier:filterPossibleValuesCellIdentifier];
        if (!cell) {
            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:filterPossibleValuesCellIdentifier];
        }
        
        NSString *possibleValue = [self.currentListFilterProperty.possibleFilterValues objectAtIndex:indexPath.row];
        cell.textLabel.text = possibleValue;
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.listFilterPresentationMode == ListFilterPresentationModeFilterList) {
        ListFilterListViewController *filterController = [[ListFilterListViewController alloc] initWithListFilterProperty:[self.listFilterProperties objectAtIndex:indexPath.row] andStyle:self.tableView.style];
    
        [[self navigationController] pushViewController:filterController animated:YES];
        [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
    } else if (self.listFilterPresentationMode == ListFilterPresentationModeFilterPossibleValues) {
        // single select!
        NSString *selectedValue = [self.currentListFilterProperty.possibleFilterValues objectAtIndex:indexPath.row];
        [self selectTableViewCellForCurrentItem:selectedValue forMaxiumSelectionCount:1 atIndexPath:indexPath];
        self.currentListFilterProperty.filterValue = selectedValue;
        [self.tableView deselectRowAtIndexPath:indexPath animated:YES]; 
    }
}


@end
