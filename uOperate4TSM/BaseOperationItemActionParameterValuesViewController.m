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
#import "OperationItemActionParameterComplexValue.h"

@implementation BaseOperationItemActionParameterValuesViewController
@synthesize operationItemActionParameter = _operationItemActionParameter;
@synthesize delegate;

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
//    XLog();
    [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_OP_IAPV_CHANGED 
                                                        object:self 
                                                      userInfo:[NSDictionary dictionaryWithObject:[self operationItemActionParameter]
                                                      forKey:kOperationItemActionParameter]];

    if (self.delegate 
        && [self.delegate conformsToProtocol:@protocol(OperationItemActionParameterValuesViewControllerDelegate)]) {
        [self.delegate valueChangedForOperationItemActionParameter: self.operationItemActionParameter]; 
    }
    
    [self setInfoContent];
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
    
    NSString *infoText;
    if (param.executionCommand) {
        infoText = param.executionCommand;
    }else {
        if (param.isRequired) {
            infoText = NSLocalizedString(@"required parameter, please specify the value.", @"Infosection in ActionParameterValues Dialog");
        } else {
            infoText = NSLocalizedString(@"not used (see documentation for default value).", @"Infosection in ActionParameterValues Dialog");
        }
    }
    
    self.sectionInfoContent = infoText;
    self.sectionInfoTitleLabel.text = [NSString stringWithFormat:
                                       NSLocalizedString(@"Parameter %@ as used", @"Header Infosection in ActionParameterValues Dialog"), 
                                       [param name]];
}

#pragma mark - OperationItemActionParameterValuesViewControllerDelegate 

- (void)valueChangedForOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
//    XLog();
//    XLog(@"Current Parameter = %@ SubParameter = %@ ", self.operationItemActionParameter.name, operationItemActionParameter.name);

    if (operationItemActionParameter.parameterValue.operationItemActionParameterValue) {
        if (!self.operationItemActionParameter.parameterValue.operationItemActionParameters) {
            self.operationItemActionParameter.parameterValue.operationItemActionParameters = [[NSMutableArray alloc] initWithObjects:operationItemActionParameter, nil];
        } else {
            if (![self.operationItemActionParameter.parameterValue.operationItemActionParameters containsObject:operationItemActionParameter]) {
                [self.operationItemActionParameter.parameterValue.operationItemActionParameters addObject:operationItemActionParameter];               
            }
        }
//        XLog(@"added new Parameter=%@", operationItemActionParameter.name);
    } else {
        if (self.operationItemActionParameter.parameterValue.operationItemActionParameters) {
            [self.operationItemActionParameter.parameterValue.operationItemActionParameters removeObject:operationItemActionParameter];
//         XLog(@"removed new Parameter=%@", operationItemActionParameter.name);
        }
    }
    
}

#pragma mark - TableViewHelper

- (NSString *)titleForSectionHeader {
    return NSLocalizedString(@"Possible Values", @"Possible Values in OperationItemActionParameterValuesViewController");
}

- (NSString *)titleForSectionFooter {
    NSString *description = [[self operationItemActionParameter] information];
    if (!description.length 
        && !self.operationItemActionParameter.isRequired 
        && [[[self operationItemActionParameter] validPossibleValues] count] > 1) {
        description = NSLocalizedString(@"By de-selecting all values, the parameter will be ignored within the command to be executed.", @"Default Description for optional ParameterValues"); 
    }
    return description; 
}

-(void)dealloc {
    self.delegate = nil;
}

@end
