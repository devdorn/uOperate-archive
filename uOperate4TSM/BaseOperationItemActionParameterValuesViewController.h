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

@protocol OperationItemActionParameterValuesViewControllerDelegate <NSObject> 

-(void)operationItemActionParameterValuesViewController:(BaseOperationItemActionParameterValuesViewController *)operationItemActionParameterValuesViewController 
                  didChangeOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;
@end


@interface BaseOperationItemActionParameterValuesViewController : ViewWithInfoSectionViewController

@property (nonatomic, strong) OperationItemActionParameter *operationItemActionParameter;
@property (nonatomic, weak) id<OperationItemActionParameterValuesViewControllerDelegate> delegate;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;
- (void)setInfoContent;
- (void)valueChanged;
- (NSMutableArray *)operationItemActionParameterValuesForList:(NSArray *)list;
- (NSString *)titleForSectionHeader;
- (NSString *)titleForSectionFooter;

@end