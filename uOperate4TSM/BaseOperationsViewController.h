//
//  BaseOperationsUITableViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseViewController.h"
#import "ActionPropertiesViewController.h"
#import "OperationsDetail.h"

#define CellIdentifier @"Default1Cell"

@class Server;

@protocol OperationsViewControllerDataSource <NSObject>

- (id<OperationsDetail>)operationsViewController:(UIViewController *)viewController 
             operationsDetailForRowAtIndexPath:(NSIndexPath *)indexPath;

@end


@interface BaseOperationsViewController : BaseViewController <UIActionSheetDelegate, UIPopoverControllerDelegate, UITableViewDataSource, UITableViewDelegate, ActionPropertiesViewControllerDelegate, OperationsViewControllerDataSource>

@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic, strong) Server *currentServer;
@property (nonatomic, strong) UIBarButtonItem *refreshButton;
@property (nonatomic, strong) UIBarButtonItem *actionButton;
@property (nonatomic, strong) UIView *toolbarView;
@property (nonatomic, strong) UILabel *toolbarViewLabel;
@property (nonatomic, strong) UIPopoverController *infoPopover;

- (void)setToolbarMessage:(NSString *)message;

/*to override*/
- (void)refreshData:(id)sender;
- (void)chooseAction:(id)sender;
- (void)dialogOKCancelActionWithTitle:(NSString *)title;

@end
