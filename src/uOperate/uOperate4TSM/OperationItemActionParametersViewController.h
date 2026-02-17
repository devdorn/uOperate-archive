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

@class OperationItemAction;
@class OperationItemActionParameter;
@class OperationItemActionParametersViewController;

@protocol OperationItemActionParametersViewControllerDelegate <NSObject>

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController
didChangeOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction;

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter;

@optional
- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController needsDataForOperationItemActionParameter:(OperationItemActionParameter *)parameter
                                          withBlock:(void (^)(id data, NSError * error))block;

- (NSArray *)customCommandsForOperationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController andOperationItemAction:(OperationItemAction *)action;

@end

@interface OperationItemActionParametersViewController : ViewWithInfoSectionViewController<UITableViewDataSource, UITableViewDelegate, OperationItemActionParameterValuesViewControllerDelegate> {
    UIBarButtonItem *_cancelButton;
    UIBarButtonItem *_executeButton;
}

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, weak) id<OperationItemActionParametersViewControllerDelegate> delegate;
@property (nonatomic, strong) OperationItemAction *operationItemAction;
@property (nonatomic, strong) NSMutableDictionary *sectionHeaders;
@property (nonatomic, strong) NSMutableDictionary *sectionFooters;
@property (nonatomic, strong) UIBarButtonItem *executeButton;

+ (UITableViewCell *)tableView:(UITableView *)tableView cellForOperationItemActionParameter:(OperationItemActionParameter *) parameter andIndexPath:(NSIndexPath *)indexPath;

- (id)initWithOperationItemAction:(OperationItemAction *)operationItemAction;

@end
