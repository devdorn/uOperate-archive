//
//  OperationItemActionParametersViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "TableViewWithInfoSectionViewController.h"
#import "OperationItemActionParametersViewControllerDelegate.h"
#import "OperationItemActionParameterValuesViewController.h"

@class OperationItemAction;

@interface OperationItemActionParametersViewController : TableViewWithInfoSectionViewController<OperationItemActionParameterValuesViewControllerDelegate> {
    UIBarButtonItem *_cancelButton;
    UIBarButtonItem *_doneButton;
    NSMutableArray *_changedActionParameters;
}

@property (nonatomic, weak) id<OperationItemActionParametersViewControllerDelegate> delegate;
@property (nonatomic, strong) OperationItemAction *operationItemAction;


- (id)initWithOperationItemAction:(OperationItemAction *)operationItemAction;

@end
