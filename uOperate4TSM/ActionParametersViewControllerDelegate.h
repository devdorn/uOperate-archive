//
//  OperationItemActionParametersViewControllerDelegate.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class OperationItemActionParametersViewController;
@protocol OperationItemActionParametersViewControllerDelegate <NSObject>

- (void)actionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController
                    didChangeParameters:(NSArray *)parameters;

- (BOOL)actionParametersViewController:(OperationItemActionParametersViewController *)actionPropertiesViewController 
                 canAcceptValuesOfActionsParameters:(NSArray *)parameters;

@end