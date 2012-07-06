//
//  BaseOperationItemActionParameterValuesController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItemActionParameterValuesViewController.h"
#import "OperationItemActionParameter.h"

@implementation BaseOperationItemActionParameterValuesViewController
@synthesize delegate = _delegate;
@synthesize operationItemActionParameter = _operationItemActionParameter;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super init];
    if (self) {
        _operationItemActionParameter = operationItemActionParameter;
        [self setTitle:[[self operationItemActionParameter] name]];
    }
    return self;
}
@end
