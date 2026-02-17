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

@protocol OperationItemActionParameterValuesViewControllerParentDelegate <NSObject>
- (void)valueChangedForOperationItemActionParameterValueSubOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;
@end

@protocol OperationItemActionParameterValuesViewControllerDelegate <NSObject>
@optional
- (void)needsDataForOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter
                                       withBlock:(void (^)(id data, NSError * error))block;
- (BOOL)evaluateOperationItemActionParameterWithChangedParameter:(OperationItemActionParameter *)parameter;
@end

@interface BaseOperationItemActionParameterValuesViewController : ViewWithInfoSectionViewController<OperationItemActionParameterValuesViewControllerParentDelegate> 

@property (nonatomic, strong) OperationItemActionParameter *operationItemActionParameter;
@property (nonatomic, strong) OperationItemActionParameterComplexValue *previousParameterValue;
@property (nonatomic, strong) UIBarButtonItem *doneButton;
@property (nonatomic, strong) UIBarButtonItem *cancelButton;

@property (nonatomic, weak) id <OperationItemActionParameterValuesViewControllerDelegate> delegate;
@property (nonatomic, weak) id <OperationItemActionParameterValuesViewControllerParentDelegate> parentDelegate;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;
- (void)valueChanged;

- (void)setInfoContent;
- (void)endDialog;
- (void)cancel:(id)sender;
- (void)done:(id)sender;

@end