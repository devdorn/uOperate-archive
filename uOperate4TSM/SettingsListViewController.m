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


#pragma mark - TableView Delegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    return [UTThemeManager tableView:self.tableView viewForHeaderWithSectionTitle:[self tableView:tableView titleForHeaderInSection:section]];
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return @""; //[NSString stringWithFormat:@"Headline %d", section];
}

// DUMMY
//- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
//    SettingsListViewController *settings2 = [[SettingsListViewController alloc] initWithStyle:UITableViewStyleGrouped];
//    settings2.subController = YES;
//    [[self navigationController] pushViewController:settings2 animated:YES];
//}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    UITableViewCell *cell;
    
    if (indexPath.section == 0) {
        switch (indexPath.row) {
            case 0:{
                //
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
                //
                break;
            }
            default:
                break;
        }
    }

    return cell;
}

@end
