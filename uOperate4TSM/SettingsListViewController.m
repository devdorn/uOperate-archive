//
//  SettingsListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "SettingsListViewController.h"
#import "SettingsManager.h"
#import "BaseCell.h"
#import "Session.h"
#import "UIView+Size.h"

#import "RegexTestViewController.h"

#define kBaseUrl @"BaseUrl"
#define kMaxRecords @"MaxRecords"

@implementation SettingsListViewController

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        self.title = [Common localizedStringWithLocalisationPrefix:@"SettingsListViewController.title"];
        self.valid = YES;
    }
    return self;
}

-(void)viewDidLoad {
    [super viewDidLoad];

    self.cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel
                                                                      target:self
                                                                      action:@selector(cancel:)];
    self.cancelButton.accessibilityLabel = @"Cancel settings";
    
    [[self navigationItem] setLeftBarButtonItem:self.cancelButton animated:YES];
    
    self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                    target:self
                                                                    action:@selector(done:)];
    self.doneButton.accessibilityLabel = @"Done settings";
    
    [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:self.doneButton, nil]
                                         animated:YES];
    
    // identifier and nibname are the same
    UINib *nib = [UINib nibWithNibName:FormFieldCell.cellIdentifier bundle:nil];
    [[self tableView] registerNib:nib forCellReuseIdentifier:FormFieldCell.nibName];
    
    self.useDemoData = [SettingsManager sharedManager].useDemoData;
    self.baseUrl = [SettingsManager sharedManager].baseServerUrl;
    self.maxRecordsPerPage = [SettingsManager sharedManager].maxRecordsPerPage;
}

- (void)endDialog {
    [[self view] endEditing:YES];
    if (self.isSubController) {
        [[self navigationController] popViewControllerAnimated:YES];
    } else {
        [self.parentViewController dismissViewControllerAnimated:YES completion:NULL];
    }
}

- (void)cancel:(id)sender {
    [self endDialog];
}

- (void)done:(id)sender {
    if (!self.isValid) {
        return;
    }
    
    if (!self.baseUrl.length) {
        self.useDemoData = YES;
    }
    
    [SettingsManager sharedManager].useDemoData = self.useDemoData;
    [SettingsManager sharedManager].baseServerUrl = self.baseUrl;
    [SettingsManager sharedManager].maxRecordsPerPage = self.maxRecordsPerPage;
    
    [self endDialog];
}


#pragma mark - FormField Delegate
- (BOOL)textFieldShouldReturn:(BaseFormFieldCell *)baseFormFieldCell {
    UITextField *textField = baseFormFieldCell.textField;
    if ([textField.key isEqual: kBaseUrl]) {
        self.baseUrl = textField.text;
        if (!textField.text.length) {
            self.demoDataSwitch.on = YES;
            self.useDemoData = YES;
            self.demoDataSwitch.enabled = NO;
        } else {
            self.demoDataSwitch.enabled = YES;
        }
    }
    
    if ([textField.key isEqual:kMaxRecords]) {
        if (!textField.text.length) {
            self.valid = NO;
            return NO;
        }
        
        self.maxRecordsPerPage = [textField.text integerValue];
    }

    self.valid = YES;
    [[self view] endEditing:YES];
    
    return YES;
}

- (void)useDummyData:(id)sender {
    self.useDemoData = ((UISwitch *)sender).on;
}

- (UISwitch *)demoDataSwitch {
    if (!_demoDataSwitch) {
        CGRect frame = CGRectMake(0, 0, 94.0, 27.0);
        _demoDataSwitch = [[UISwitch alloc]initWithFrame:frame];
        _demoDataSwitch.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin;
        
        [_demoDataSwitch addTarget:self action:@selector(useDummyData:) forControlEvents:UIControlEventValueChanged];
    }
    _demoDataSwitch.on = self.useDemoData;
    
    return _demoDataSwitch;
}

#pragma mark - TableView Delegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        return 1;
    }
    if (section == 2) {
        return 1;
    }

    return 2;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 3;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    return [UTThemeManager tableView:self.tableView viewForHeaderWithSectionTitle:[self tableView:tableView titleForHeaderInSection:section]];
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    UIView *view = nil;
    NSString *text = [self tableView:tableView titleForFooterInSection:section];
    if (text) {
        view = [UTThemeManager tableView:self.tableView viewForFooterWithText:text];
    }
    return view;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    if (section == 1) {
        return [Common localizedStringWithLocalisationPrefix:@"SettingsListViewController.demoSettings"];
    }
    return nil;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    if (section == [self numberOfSectionsInTableView:tableView] -1) {
        return [NSString stringWithFormat:@"Version: %@", [[Session sharedSession]appVersion]];
    }
    return nil;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    UITableViewCell *cell;

    if (indexPath.section == 0) {
        FormFieldCell *formFieldCell = [[self tableView] dequeueReusableCellWithIdentifier:FormFieldCell.cellIdentifier];
        formFieldCell.label.text = [Common localizedStringWithLocalisationPrefix:@"SettingsListViewController.maxRecordsPerPage"];
        formFieldCell.delegate = self;
        
        UITextField *textField = formFieldCell.textField;
        textField.placeholder = NOTSET_STRING;
        textField.key = kMaxRecords;
        textField.text = [NSString stringWithFormat: @"%d", self.maxRecordsPerPage];;
        textField.keyboardType = UIKeyboardTypeDecimalPad;
        textField.autocorrectionType = UITextAutocorrectionTypeNo;
        textField.accessibilityLabel = formFieldCell.label.text;
        
        cell = formFieldCell;
        return cell;
    }
    
    if (indexPath.section == 1) {
        switch (indexPath.row) {
            case 0:{
                FormFieldCell *formFieldCell = [[self tableView] dequeueReusableCellWithIdentifier:FormFieldCell.cellIdentifier];
                formFieldCell.label.text = [Common localizedStringWithLocalisationPrefix:@"SettingsListViewController.baseUrl"];
                formFieldCell.delegate = self;
                
                UITextField *textField = formFieldCell.textField;
                textField.placeholder = NOTSET_STRING;
                textField.key = kBaseUrl;
                textField.text = (self.baseUrl) ?: @"";
                textField.keyboardType = UIKeyboardTypeURL;
                textField.autocorrectionType = UITextAutocorrectionTypeNo;
                textField.accessibilityLabel = formFieldCell.label.text;
                
                cell = formFieldCell;
                break;
            }
            case 1:{
                NSString *demoDataIdentifier = @"demoDataIdentifier";
                cell = [self.tableView dequeueReusableCellWithIdentifier:demoDataIdentifier];
                
                if (!cell) {
                    cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:demoDataIdentifier];
                    cell.textLabel.text = [Common localizedStringWithLocalisationPrefix:@"SettingsListViewController.useDemoData"];
                    
                    self.demoDataSwitch.center = cell.center;
                    self.demoDataSwitch.right = cell.right;
                    self.demoDataSwitch.accessibilityLabel = cell.textLabel.text;
                }
                
                [cell.contentView addSubview:self.demoDataSwitch];
                break;
            }
            default:
                break;
        }
    }

    if (indexPath.section == 2) {
        NSString *regExIdentifier = @"regExIdentifier";
        cell = [self.tableView dequeueReusableCellWithIdentifier:regExIdentifier];
        if (!cell) {
            cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:regExIdentifier];
            cell.textLabel.text = @"Regex Tester";
           [cell setAccessoryType:UITableViewCellAccessoryDisclosureIndicator];
        }
    }

    return cell;
}

- (void)tableView:(UITableView *)tableView didDeselectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 2) {
        RegexTestViewController *controller = [[RegexTestViewController alloc] init];
        [self.navigationController pushViewController:controller animated:YES];
        [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
    } else {
        [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
    }
}

@end
