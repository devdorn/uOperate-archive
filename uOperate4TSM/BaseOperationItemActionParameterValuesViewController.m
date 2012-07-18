//
//  BaseOperationItemActionParameterValuesController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItemActionParameterValuesViewController.h"
#import "OperationItemActionParameter.h"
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

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    //last cleaning stuff
  
//    XLog(@"current parameter : %@", self.operationItemActionParameter.name);
//    
    // if we don't have a value, than we can't have values for sub parameters also!
    if (!self.operationItemActionParameter.parameterValue.operationItemActionParameterValue) {
        XLog(@"cleaning %d parameters, because, we don't have a current value for %@", self.operationItemActionParameter.parameterValue.operationItemActionParameters.count, self.operationItemActionParameter.name);
        [self valueChanged];
    }
    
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
        [self.delegate valueChangedForOperationItemActionParameterValueSubOperationItemActionParameter: self.operationItemActionParameter]; 
    }
    
    [self setInfoContent];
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

- (void)valueChangedForOperationItemActionParameterValueSubOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
//    XLog(@"parent parameter = %@ current sub parameter = %@ ", self.operationItemActionParameter.name, operationItemActionParameter.name);
    
    if (operationItemActionParameter.parameterValue.operationItemActionParameterValue) {
        if (!self.operationItemActionParameter.parameterValue.operationItemActionParameters) {
            self.operationItemActionParameter.parameterValue.operationItemActionParameters = [[NSMutableArray alloc] initWithObjects:operationItemActionParameter, nil];
        } else {
            if (![self.operationItemActionParameter.parameterValue.operationItemActionParameters containsObject:operationItemActionParameter]) {
                [self.operationItemActionParameter.parameterValue.operationItemActionParameters addObject:operationItemActionParameter];               
            }
        }
    } else {
        if (self.operationItemActionParameter.parameterValue.operationItemActionParameters) {
            self.operationItemActionParameter.parameterValue.operationItemActionParameters = nil;
        }
    }
}

-(void)dealloc {
    self.delegate = nil;
}

@end
