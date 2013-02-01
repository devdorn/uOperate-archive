//
//  SettingsListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseUITableViewController.h"
#import "FormFieldCellDelegate.h"
#import "FormFieldCell.h"

@interface SettingsListViewController : BaseUITableViewController <FormFieldCellDelegate>

@property (nonatomic, strong) UIBarButtonItem *cancelButton;
@property (nonatomic, strong) UIBarButtonItem *doneButton;
@property (nonatomic, strong) UISwitch *demoDataSwitch;

@property (nonatomic, copy) NSString *baseUrl;
@property (nonatomic) BOOL useDemoData;
@property (nonatomic) NSUInteger maxRecordsPerPage;

@property (nonatomic, getter = isSubController) BOOL subController;
@property (nonatomic, getter = isValid) BOOL valid;

@end
