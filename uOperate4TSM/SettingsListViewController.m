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
#import "FormFieldCell.h"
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
    [self endDialog];
}


#pragma mark - FormField Delegate
- (BOOL)textFieldShouldReturn:(BaseFormFieldCell *)baseFormFieldCell {
    UITextField *textField = baseFormFieldCell.textField;
    if (textField.key == kBaseUrl) {
        [[SettingsManager sharedManager] setBaseServerUrl:textField.text];
    }
    
    [[self view] endEditing:YES];
    
    return YES;
}

- (void)useDummyData:(id)sender {
	[[SettingsManager sharedManager] setUseDummyData:((UISwitch *)sender).on];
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
                textField.text = [[SettingsManager sharedManager] baseServerUrl];
                textField.keyboardType = UIKeyboardTypeURL;
                
                cell = formFieldCell;
                break;
            }
            case 1:{
                cell = [[BaseCell alloc] init];
                CGRect frame = CGRectMake(0, 0, 94.0, 27.0);
                UISwitch *dummySwitch = [[UISwitch alloc]initWithFrame:frame];
                dummySwitch.center = cell.center;
                dummySwitch.right = cell.right;
                dummySwitch.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin;
                
                [dummySwitch addTarget:self action:@selector(useDummyData:) forControlEvents:UIControlEventValueChanged];
                dummySwitch.on = [[SettingsManager sharedManager] useDummyData];
                cell.textLabel.text = @"Use Dummy Data";
                [cell.contentView addSubview:dummySwitch];
                break;
            }
            default:
                break;
        }
    }

    return cell;
}

@end
