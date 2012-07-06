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
@class OperationItemActionParameterValuesViewController;

@protocol OperationItemActionParameterValuesViewControllerDelegate <NSObject> 

-(void)operationItemActionParameterValuesViewController:(OperationItemActionParameterValuesViewController *)operationItemActionParameterValuesViewController 
                  didChangeOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;
@end


@interface BaseOperationItemActionParameterValuesViewController : ViewWithInfoSectionViewController

@property (nonatomic, strong) OperationItemActionParameter *operationItemActionParameter;
@property (nonatomic, weak) id<OperationItemActionParameterValuesViewControllerDelegate> delegate;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;

@end