//
//  ActionPropertyViewControllerDelegate.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class ActionParametersViewController;
@protocol ActionParametersViewControllerDelegate <NSObject>

- (void)actionPropertiesViewController:(ActionParametersViewController *)actionPropertiesViewController
                    didChangeProperties:(NSArray *)properties;

- (BOOL)actionPropertiesViewController:(ActionParametersViewController *)actionPropertiesViewController 
                 canAcceptValuesOfActionsProperties:(NSArray *)properties;

@end

