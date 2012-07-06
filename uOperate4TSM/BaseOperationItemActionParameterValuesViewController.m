//
//  BaseOperationItemActionParameterValuesController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItemActionParameterValuesViewController.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "BaseUOperateModel.h"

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

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated]; 
    [self setInfoContent];
}

- (void)viewDidDisappear:(BOOL)animated {
	[super viewDidDisappear:animated];
    [[self view] endEditing:YES];
}

- (void)valueChanged {
    if ([self delegate]
        && [[self delegate] conformsToProtocol:@protocol(OperationItemActionParameterValuesViewControllerDelegate)]) {
        [[self delegate] operationItemActionParameterValuesViewController:self 
                                    didChangeOperationItemActionParameter:[self operationItemActionParameter]];
        [self setInfoContent];
    }
}

- (NSMutableArray *)operationItemActionParameterValuesForList:(NSArray *)list {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    for (id<BaseUOperateModel> item in list) {
        OperationItemActionParameterValue *value = [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:[item title] andOperationItemActionParameter:self.operationItemActionParameter];
        
        [result addObject:value];
    }
    return result;
}


- (void)setInfoContent {
    OperationItemActionParameter *param = [self operationItemActionParameter];
    
    NSString *text;
    if (param.executionCommand) {
        text = param.executionCommand;
    }else {
        if (param.isRequired) {
            text = NSLocalizedString(@"required parameter, please specify the value.", @"Infosection in ActionParameterValues Dialog");
        } else {
            text = NSLocalizedString(@"not used (see documentation for default value).", @"Infosection in ActionParameterValues Dialog");
        }
    }
    
    self.sectionInfoContent = text;
    
    self.sectionInfoTitleLabel.text = [NSString stringWithFormat:
                                       NSLocalizedString(@"Parameter %@ as used", @"Header Infosection in ActionParameterValues Dialog"), 
                                       [param name]];
}

- (void)dealloc {
    self.delegate = nil;
}

@end
