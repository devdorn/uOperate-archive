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

#define kBaseUrl @"BaseUrl"
#define FormFieldCellIdentifier @"FormFieldCell"

@implementation SettingsListViewController

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        self.title = [Common localizedStringWithLocalisationPrefix:@"SettingsListViewController.title"];
        self.tableView.allowsSelection = NO;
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
    UINib *nib = [UINib nibWithNibName:FormFieldCellIdentifier bundle:nil];
    [[self tableView] registerNib:nib forCellReuseIdentifier:FormFieldCellIdentifier];
    
    self.useDemoData = [[SettingsManager sharedManager] useDemoData];
    self.baseUrl = [[SettingsManager sharedManager] baseServerUrl];
}

- (void)endDialog {
    [[self view] endEditing:YES];
    if (self.isSubController) {
        [[self navigationController] popViewControllerAnimated:YES];
    } else {
        // TODO: call (delegate?) controller which presented us!
        [self.parentViewController dismissModalViewControllerAnimated:YES];
    }
}

- (void)cancel:(id)sender {
    [self endDialog];
}

- (void)done:(id)sender {
    if (!self.baseUrl.length) {
        self.useDemoData = YES;
    }
    [[SettingsManager sharedManager] setUseDemoData:self.useDemoData];
    [[SettingsManager sharedManager] setBaseServerUrl:self.baseUrl];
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
    return 2;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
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

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    if (section == [self numberOfSectionsInTableView:tableView] -1) {
        return [NSString stringWithFormat:@"Version: %@", [[Session sharedSession]appVersion]];
    }
    return nil;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    UITableViewCell *cell;
    
    if (indexPath.section == 0) {
        switch (indexPath.row) {
            case 0:{
                FormFieldCell *formFieldCell = [[self tableView] dequeueReusableCellWithIdentifier:FormFieldCellIdentifier];
                formFieldCell.label.text = @"BaseUrl";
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
                cell = [[BaseCell alloc] init];
                cell.textLabel.text = @"Use Demo Data";

                self.demoDataSwitch.center = cell.center;
                self.demoDataSwitch.right = cell.right;
                self.demoDataSwitch.accessibilityLabel = cell.textLabel.text;
                [cell.contentView addSubview:self.demoDataSwitch];
                break;
            }
            default:
                break;
        }
    }

    return cell;
}

@end
