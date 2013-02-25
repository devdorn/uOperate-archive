//
//  ListFilterListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ListFilterListViewController.h"
#import "ListFilterProperty.h"
#import "BaseFormFieldCell.h"
#import "BaseCell.h"

@interface ListFilterListViewController (){
    NSMutableArray *_previousListFilterProperties;
    ListFilterProperty *_previousListFilterProperty;
}
@end

@implementation ListFilterListViewController

- (id)initWithListFilterProperties:(NSArray *)listFilterProperties andStyle:(UITableViewStyle)style {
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

- (id)initWithListFilterProperties:(NSMutableArray *)listFilterProperties{
    return [self initWithListFilterProperties:listFilterProperties andStyle:UITableViewStylePlain];
}

- (id)initWithListFilterProperty:(ListFilterProperty *)listFilterProperty andStyle:(UITableViewStyle)style {
    self = [self initWithStyle:style];
    if (self) {
        self.title = listFilterProperty.title;
        self.currentListFilterProperty = listFilterProperty;
        // backup for cancel
        _previousListFilterProperty = [listFilterProperty copy];

        self.listFilterPresentationMode = ListFilterPresentationModeFilterPossibleValues;
        
        if (listFilterProperty.multiselect) {
            self.cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel
                                                                              target:self
                                                                              action:@selector(cancelFilterValues:)];
            [[self navigationItem] setLeftBarButtonItem:self.cancelButton animated:YES];
            
            self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                            target:self
                                                                            action:@selector(done:)];
            
            [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:self.doneButton, nil]
                                                 animated:YES];
        }
    }
    return self;
}

- (id)initWithListFilterProperty:(ListFilterProperty *)listFilterProperty {
    return [self initWithListFilterProperty:listFilterProperty andStyle:UITableViewStylePlain];
}


- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.contentSizeForViewInPopover = self.view.frame.size;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    // we need to know when taped outside
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(tapOut:)
                                                 name:NOTIFICATION_GLOBAL_TAP
                                               object:self.view.window];
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


- (void)tapOut:(NSNotification *)notification {
    UIGestureRecognizer *gestureRecognizer =  [[notification userInfo] objectForKey:kGlobalGestureRecognizer];
    CGPoint point = [gestureRecognizer locationInView:self.view];
    
    UIView *hitView = [self.view hitTest:point withEvent:nil];
    
    if([hitView isKindOfClass:[UIResponder class]]
       && [hitView canBecomeFirstResponder]) {
        [hitView becomeFirstResponder];
    } else {
        // last chance (mybe we hit test left / or right view of Textviews
        if (![hitView.superview isKindOfClass:[UITextField class]]) {
            [self.view endEditing:YES];
        }
    }
}

- (void)doneWithBool:(BOOL)done {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(ListFilterListViewControllerDelegate)]) {
        [self.delegate listFilterListViewController:self doneFiltering:done];
    } else {
        [[self navigationController] popViewControllerAnimated:YES];
    }
}

- (void)reset {
    // set backup
    for (ListFilterProperty *prop in self.listFilterProperties) {
        for (ListFilterProperty *backupProp in _previousListFilterProperties) {
            if ([prop isEqual:backupProp]) {
                prop.filterValues = backupProp.filterValues;
                break;
            }
        }
    }
}

- (void)cancel:(id)sender {
    [self reset];
    [self doneWithBool:NO];
}

- (void)cancelFilterValues:(id)sender {
    self.currentListFilterProperty.filterValues = _previousListFilterProperty.filterValues;
    [self doneWithBool:NO];
}

- (void)done:(id)sender {
    [self doneWithBool:YES];
}

- (NSMutableArray *)sourceItems {
    NSMutableArray *result;

    if (self.listFilterPresentationMode == ListFilterPresentationModeFilterList) {
        result = [self.listFilterProperties mutableCopy];
    } else if (self.listFilterPresentationMode == ListFilterPresentationModeFilterPossibleValues) {
        result = self.currentListFilterProperty.possibleFilterValues;
    }
    
    return  result;
}


#pragma mark - FormField Delegate
- (void)saveTextInputFromTextField:(UITextField *)textField {
    ListFilterProperty *listFilterProperty;
    for (ListFilterProperty *property in self.sourceItems) {
        if ([Common string:property.name isEqualToString:textField.key]) {
            listFilterProperty = property;
            break;
        }
    }
    
    if (listFilterProperty) {
        if (textField.text.length) {
            listFilterProperty.filterValue = textField.text;
        } else {
            listFilterProperty.filterValue = nil;
        }
    }
    
    [[self view] endEditing:YES];
}

- (BOOL)textFieldShouldReturn:(BaseFormFieldCell *)baseFormFieldCell {
    UITextField *textField = baseFormFieldCell.textField;
    [self saveTextInputFromTextField:textField];
    
    return YES;
}

#pragma mark - TableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.sourceItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    BaseCell *cell;
        
    if (self.listFilterPresentationMode == ListFilterPresentationModeFilterList) {
        static NSString *filterCellIdentifier = @"FilterCell";
        static NSString *filterCellWithTextFieldIdentifier = @"FilterCellWithTextField";
        
        ListFilterProperty *listFilterProperty = [self.sourceItems objectAtIndex:indexPath.row];
        if (listFilterProperty.possibleFilterValues.count) {
            cell = [tableView dequeueReusableCellWithIdentifier:filterCellIdentifier];
            if (!cell) {
                cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:filterCellIdentifier];
            }
            cell.detailTextLabel.text = (listFilterProperty.filterValue) ?: NOTSET_STRING;
            if (listFilterProperty.filterValues && listFilterProperty.filterValues.count > 1) {
                cell.detailTextLabel.text = @"...";
            }
            cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
            cell.textLabel.text = listFilterProperty.title;
            
        } else {
            UITextField *textField;
            NSInteger tag = 150471;
            BaseFormFieldCell *formFieldCell = [tableView dequeueReusableCellWithIdentifier:filterCellWithTextFieldIdentifier];
            if (!formFieldCell) {
                NSString *formFieldNibName = @"FormFieldCell";
                UINib *nib = [UINib nibWithNibName:formFieldNibName bundle:nil];
                [[self tableView] registerNib:nib forCellReuseIdentifier:formFieldNibName];
                formFieldCell = [[self tableView] dequeueReusableCellWithIdentifier:formFieldNibName];
                formFieldCell.delegate = self;
                
                textField = formFieldCell.textField;
                textField.placeholder = NOTSET_STRING;
                textField.tag = tag;
                textField.key = listFilterProperty.name;
                [cell.contentView addSubview:textField];

                formFieldCell.label.text = listFilterProperty.title;
                
            } else {
                textField = (UITextField *)[cell viewWithTag:tag];
            }
            
            if (listFilterProperty.filterValue) {
                formFieldCell.value = listFilterProperty.filterValue;
            }
            
            cell = formFieldCell;
        }
    } else if (self.listFilterPresentationMode == ListFilterPresentationModeFilterPossibleValues) {
        static NSString *filterPossibleValuesCellIdentifier = @"FilterPossibleValuesCell";
        cell = [tableView dequeueReusableCellWithIdentifier:filterPossibleValuesCellIdentifier];
        if (!cell) {
            cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:filterPossibleValuesCellIdentifier];
        }
        
        NSString *possibleValue = [self.sourceItems objectAtIndex:indexPath.row];
        cell.textLabel.text = possibleValue;
        
        if ([self.currentListFilterProperty.filterValues containsObject:possibleValue]) {
            [self selectCell:cell];
        } else {
            [cell setAccessoryType:UITableViewCellAccessoryNone];
            [self deselectCell:cell];
        }

        self.selectedItems = self.currentListFilterProperty.filterValues;
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.listFilterPresentationMode == ListFilterPresentationModeFilterList) {
        ListFilterProperty *listFilterProperty = [self.sourceItems objectAtIndex:indexPath.row];

        if (listFilterProperty.possibleFilterValues.count) {
            ListFilterListViewController *filterController = [[ListFilterListViewController alloc] initWithListFilterProperty:listFilterProperty andStyle:self.tableView.style];
            filterController.view.frame = self.view.frame;
            [[self navigationController] pushViewController:filterController animated:YES];
        }
        
        [tableView deselectRowAtIndexPath:indexPath animated:NO]; 
        
    } else if (self.listFilterPresentationMode == ListFilterPresentationModeFilterPossibleValues) {
        NSString *selectedValue = [self.sourceItems objectAtIndex:indexPath.row];
        // single select!
        if (!self.currentListFilterProperty.isMultiselect) {
            [self selectTableViewCellForCurrentItem:selectedValue forMaxiumSelectionCount:1 atIndexPath:indexPath];
            self.currentListFilterProperty.filterValue = self.selectedItem;
            [[self navigationController] popViewControllerAnimated:YES];
        } else {
            XLog(@"self.currentListFilterProperty.filterValues.count = %d", self.currentListFilterProperty.filterValues.count);
            [self selectTableViewCellForCurrentItem:selectedValue forMaxiumSelectionCount:self.sourceItems.count atIndexPath:indexPath];
            self.currentListFilterProperty.filterValues = self.selectedItems;
            XLog(@"self.currentListFilterProperty.filterValues.count = %d", self.currentListFilterProperty.filterValues.count);
        }
    }
}

- (void)dealloc {
    self.delegate = nil;
}

@end
