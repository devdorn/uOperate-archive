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

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
    }
    return self;
}

- (id)initWithListFilterProperties:(NSMutableArray *)listFilterProperties andStyle:(UITableViewStyle)style {
    self = [self initWithStyle:style];
    if (self) {
        self.title = @"Filter";
        
        self.listFilterProperties = listFilterProperties;
        // backup for cancel 
         _previousListFilterProperties = [[NSMutableArray alloc] initWithArray:listFilterProperties copyItems:YES];
        self.listFilterPresentationMode = ListFilterPresentationModeFilterList;

        self.cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel 
                                                                          target:self 
                                                                          action:@selector(cancel:)];
        [[self navigationItem] setLeftBarButtonItem:self.cancelButton animated:YES];
        
        self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone 
                                                                        target:self 
                                                                        action:@selector(done:)];
        
        [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:self.doneButton, nil] 
                                             animated:YES];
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
        self.title = listFilterProperty.title;
    }
    return self;
}

- (id)initWithListFilterProperty:(ListFilterProperty *)listFilterProperty {
    return [self initWithListFilterProperty:listFilterProperty andStyle:UITableViewStylePlain];
}

- (void)doneWithBool:(BOOL)done {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(ListFilterListViewControllerDelegate)]) {
        [self.delegate listFilterListViewController:self doneFiltering:done];
    }
}

- (void)cancel:(id)sender {
    // set backup
    self.listFilterProperties = [[NSMutableArray alloc] initWithArray:_previousListFilterProperties copyItems:YES];
    [self doneWithBool:NO];
}

- (void)done:(id)sender {
    [self doneWithBool:YES];
}

- (NSMutableArray *)sourceItems {
    NSMutableArray *result;

    if (self.listFilterPresentationMode == ListFilterPresentationModeFilterList) {
        result = self.listFilterProperties;
    } else if (self.listFilterPresentationMode == ListFilterPresentationModeFilterPossibleValues) {
        result = self.currentListFilterProperty.possibleFilterValues;
    }
    
    return  result;
}

#pragma mark - TableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.sourceItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell;
        
    if (self.listFilterPresentationMode == ListFilterPresentationModeFilterList) {
        NSString *filterCellIdentifier = @"FilterCell";
        NSString *filterCellWithTextFieldIdentifier = @"FilterCellWithTextField";
        
        ListFilterProperty *listFilterProperty = [self.sourceItems objectAtIndex:indexPath.row];
        if (listFilterProperty.possibleFilterValues.count) {
            cell = [tableView dequeueReusableCellWithIdentifier:filterCellIdentifier];
            if (!cell) {
                cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:filterCellIdentifier];
            }
            cell.detailTextLabel.text = (listFilterProperty.filterValue) ?: NOTSET_STRING;
            cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
            cell.textLabel.text = listFilterProperty.title;
            
        } else {
            UITextField *textField;
            NSInteger tag = 150471;
            cell = [tableView dequeueReusableCellWithIdentifier:filterCellWithTextFieldIdentifier];
            if (!cell) {
                cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:filterCellWithTextFieldIdentifier];
                cell.accessoryType = UITableViewCellAccessoryNone;
                cell.textLabel.hidden = YES;
                cell.detailTextLabel.hidden = YES;
                
                textField = [[UITextField alloc]initWithFrame:
                                          CGRectMake(10.0f, 8.0f, cell.frame.size.width - 20.0, DEFAULT_TEXT_FIELD_HEIGHT)];
                textField.borderStyle = UITextBorderStyleRoundedRect;
                textField.clearsOnBeginEditing = NO;
                textField.rightViewMode = UITextFieldViewModeWhileEditing;
                textField.placeholder = listFilterProperty.filterValueInputInformation;
                textField.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleWidth;
                textField.tag = tag;
                //textField.delegate = self;
                [cell.contentView addSubview:textField];

            } else {
                textField = (UITextField *)[cell viewWithTag:tag];
            }

            if (listFilterProperty.filterValue) {
                textField.text = listFilterProperty.filterValue;
            }
        }
    } else if (self.listFilterPresentationMode == ListFilterPresentationModeFilterPossibleValues) {
        NSString *filterPossibleValuesCellIdentifier = @"FilterPossibleValuesCell";
        cell = [tableView dequeueReusableCellWithIdentifier:filterPossibleValuesCellIdentifier];
        if (!cell) {
            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:filterPossibleValuesCellIdentifier];
        }
        
        NSString *possibleValue = [self.sourceItems objectAtIndex:indexPath.row];
        cell.textLabel.text = possibleValue;
        if ([possibleValue isEqualToString:self.currentListFilterProperty.filterValue]) {
            [self selectCell:cell];
        } else {
            [self deselectCell:cell];
        }

        self.selectedItem = self.currentListFilterProperty.filterValue;
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.listFilterPresentationMode == ListFilterPresentationModeFilterList) {
        ListFilterProperty *listFilterProperty = [self.sourceItems objectAtIndex:indexPath.row];

        if (listFilterProperty.possibleFilterValues.count) {
            ListFilterListViewController *filterController = [[ListFilterListViewController alloc] initWithListFilterProperty:listFilterProperty andStyle:self.tableView.style];
            [[self navigationController] pushViewController:filterController animated:YES];
        }
        
        [tableView deselectRowAtIndexPath:indexPath animated:NO]; 
        
    } else if (self.listFilterPresentationMode == ListFilterPresentationModeFilterPossibleValues) {
        // single select!
        NSString *selectedValue = [self.sourceItems objectAtIndex:indexPath.row];
        [self selectTableViewCellForCurrentItem:selectedValue forMaxiumSelectionCount:1 atIndexPath:indexPath];
        self.currentListFilterProperty.filterValue = self.selectedItem;
        [[self navigationController] popViewControllerAnimated:YES];
    }
}

- (void)dealloc {
    self.delegate = nil;
}

@end
