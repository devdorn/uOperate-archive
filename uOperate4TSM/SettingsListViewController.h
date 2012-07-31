//
//  SettingsListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseUITableViewController.h"

@interface SettingsListViewController : BaseUITableViewController

@property (nonatomic, strong)  UIBarButtonItem *cancelButton;
@property (nonatomic, strong)  UIBarButtonItem *doneButton;
@property (nonatomic, getter = isSubController) BOOL subController;

@end
