//
//  OperationItemActionParametersViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "ViewWithInfoSectionViewController.h"
#import "BaseOperationItemActionParameterValuesViewController.h"
#import "OperationItemActionParameterValuesViewController.h"

@class OperationItemAction;
@class OperationItemActionParametersViewController;

@protocol OperationItemActionParametersViewControllerDelegate <NSObject>

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController
didChangeOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction;

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionPropertiesViewController 
canAcceptOperationItemActionParameterValuesOfOperationItemAction:(OperationItemAction *)operationItemAction;

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction;

@end

@interface OperationItemActionParametersViewController : ViewWithInfoSectionViewController<UITableViewDataSource, UITableViewDelegate, OperationItemActionParameterValuesViewControllerDelegate> {
    UIBarButtonItem *_cancelButton;
    UIBarButtonItem *_doneButton;
}

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, weak) id<OperationItemActionParametersViewControllerDelegate> delegate;
@property (nonatomic, strong) OperationItemAction *operationItemAction;


+ (UITableViewCell *)tableView:(UITableView *)tableView cellForOperationItemActionParameter:(OperationItemActionParameter *) parameter andIndexPath:(NSIndexPath *)indexPath;

- (id)initWithOperationItemAction:(OperationItemAction *)operationItemAction;

@end
