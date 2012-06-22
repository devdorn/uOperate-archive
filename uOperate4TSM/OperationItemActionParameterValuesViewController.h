//
//  OperationItemActionParameterValuesViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseUITableViewController.h"

@class OperationItemActionParameter;
@class OperationItemActionParameterValuesViewController;

@protocol OperationItemActionParameterValuesViewControllerDelegate <NSObject> 

-(void)operationItemActionParameterValuesViewController:(OperationItemActionParameterValuesViewController *)operationItemActionParameterValuesViewController 
                  didChangeOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;

@end

@interface OperationItemActionParameterValuesViewController : BaseUITableViewController<UITextFieldDelegate>  {
    BOOL _isRequired;
}

@property (nonatomic, strong) OperationItemActionParameter *operationItemActionParameter;
@property (nonatomic, strong) NSMutableArray *selectedItems;
@property (nonatomic, weak) id<OperationItemActionParameterValuesViewControllerDelegate> delegate;
@property (nonatomic, retain) id currentFirstResponder;

- (void)setSelectedItem:(NSIndexPath *)selectedItem; 
- (NSIndexPath *)selectedItem;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;

@end
