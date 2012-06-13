//
//  ActionPropertyViewControllerDelegate.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class ActionPropertiesViewController;
@protocol ActionPropertiesViewControllerDelegate <NSObject>

- (void)actionPropertiesViewController:(ActionPropertiesViewController *)actionPropertiesViewController
                    didChangeProperties:(NSArray *)properties;

- (BOOL)actionPropertiesViewController:(ActionPropertiesViewController *)actionPropertiesViewController 
                 canAcceptValuesOfActionsProperties:(NSArray *)properties;

@end

