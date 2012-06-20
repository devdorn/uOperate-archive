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

@interface OperationItemActionParameterValuesViewController : BaseUITableViewController {
    BOOL _hasDefaultValue;
    BOOL _hasDefaultSection;
    BOOL _isRequired;
}

@property (nonatomic, strong) OperationItemActionParameter *operationItemActionParameter;
@property (nonatomic, retain) NSIndexPath *checkedItem;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;

@end
