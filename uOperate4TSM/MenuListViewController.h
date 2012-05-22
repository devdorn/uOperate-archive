//
//  MenuListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class MainMenu;

@interface MenuListViewController : UITableViewController<UISplitViewControllerDelegate>

@property (nonatomic, strong) MainMenu *mainMenu;

- (id)initWithMainMenu:(MainMenu *)mainMenu andStyle:(UITableViewStyle)style;

@end
