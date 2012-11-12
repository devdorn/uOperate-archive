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
    [[self navigationItem] setLeftBarButtonItem:self.cancelButton animated:YES];
    
    self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                    target:self
                                                                    action:@selector(done:)];
    
    [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:self.doneButton, nil]
                                         animated:YES];
    
    // identifier and nibname are the same
    UINib *nib = [UINib nibWithNibName:FormFieldCellIdentifier bundle:nil];
    [[self tableView] registerNib:nib forCellReuseIdentifier:FormFieldCellIdentifier];
    
    self.useDummyData = [[SettingsManager sharedManager] useDummyData];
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
        self.useDummyData = YES;
    }
    [[SettingsManager sharedManager] setUseDummyData:self.useDummyData];
    [[SettingsManager sharedManager] setBaseServerUrl:self.baseUrl];
    [self endDialog];
}


#pragma mark - FormField Delegate
- (BOOL)textFieldShouldReturn:(BaseFormFieldCell *)baseFormFieldCell {
    UITextField *textField = baseFormFieldCell.textField;
    if (textField.key == kBaseUrl) {
        self.baseUrl = textField.text;
        if (!textField.text.length) {
            self.dummyDataSwitch.on = YES;
            self.useDummyData = YES;
            self.dummyDataSwitch.enabled = NO;
        } else {
            self.dummyDataSwitch.enabled = YES;
        }
    }
    
    [[self view] endEditing:YES];
    
    return YES;
}

- (void)useDummyData:(id)sender {
    self.useDummyData = ((UISwitch *)sender).on;
}

- (UISwitch *)dummyDataSwitch {
    if (!_dummyDataSwitch) {
        CGRect frame = CGRectMake(0, 0, 94.0, 27.0);
        _dummyDataSwitch = [[UISwitch alloc]initWithFrame:frame];
        _dummyDataSwitch.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin;
        
        [_dummyDataSwitch addTarget:self action:@selector(useDummyData:) forControlEvents:UIControlEventValueChanged];
    }
    _dummyDataSwitch.on = self.useDummyData;
    
    return _dummyDataSwitch;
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

//- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
//    return @"";
//}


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
                
                cell = formFieldCell;
                break;
            }
            case 1:{
                cell = [[BaseCell alloc] init];
                self.dummyDataSwitch.center = cell.center;
                self.dummyDataSwitch.right = cell.right;
                cell.textLabel.text = @"Use Dummy Data";
                [cell.contentView addSubview:self.dummyDataSwitch];
                break;
            }
            default:
                break;
        }
    }

    return cell;
}

@end
