//
//  OperationItemActionParametersViewControllerDelegate.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class OperationItemActionParametersViewController;
@class OperationItemAction;

@protocol OperationItemActionParametersViewControllerDelegate <NSObject>

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController
                    didChangeOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction;

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionPropertiesViewController 
                 canAcceptOperationItemActionParameterValuesOfOperationItemAction:(OperationItemAction *)operationItemAction;

@end