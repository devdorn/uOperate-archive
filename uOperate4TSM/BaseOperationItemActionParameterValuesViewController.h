//
//  BaseOperationItemActionParameterValuesController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "ViewWithInfoSectionViewController.h"

@class OperationItemActionParameter;
@class BaseOperationItemActionParameterValuesViewController;
@class OperationItemActionParameterComplexValue;

@protocol OperationItemActionParameterValuesViewControllerDelegate <NSObject>
- (void)valueChangedForOperationItemActionParameterValueSubOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;
@end

@interface BaseOperationItemActionParameterValuesViewController : ViewWithInfoSectionViewController<OperationItemActionParameterValuesViewControllerDelegate> {
    UIBarButtonItem *_cancelButton;
    UIBarButtonItem *_doneButton;
}

@property (nonatomic, strong) OperationItemActionParameter *operationItemActionParameter;
@property (nonatomic, strong) OperationItemActionParameterComplexValue *previousParameterValue;
@property (nonatomic, weak) id <OperationItemActionParameterValuesViewControllerDelegate> delegate;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;
- (void)valueChanged;

- (void)setInfoContent;
- (void)cancel:(id)sender;
- (void)done:(id)sender;

- (void)keyboardWillShow:(NSNotification *)notification;
- (void)keyboardWillHide:(NSNotification *)notification;

@end