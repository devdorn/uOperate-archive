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
#import "OperationItemActionParameterComplexValue.h"

@implementation BaseOperationItemActionParameterValuesViewController

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super init];
    if (self) {
        _operationItemActionParameter = operationItemActionParameter;
        // save value in case of "cancel"
        _previousParameterValue = [operationItemActionParameter.parameterValue copy];
        
        _cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel 
                                                                      target:self 
                                                                      action:@selector(cancel:)];
        [[self navigationItem] setLeftBarButtonItem:_cancelButton animated:YES];
        
        _doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                    target:self 
                                                                    action:@selector(done:)];

        [[self navigationItem] setRightBarButtonItem:_doneButton animated:YES];
        _doneButton.enabled = self.operationItemActionParameter.hasValidParameterValue;
        
        [self setTitle:[[self operationItemActionParameter] name]];
        
    }
    return self;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self setInfoContent];

    // register for keyboard notifications
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(keyboardWillShow:)
                                                 name:UIKeyboardWillShowNotification
                                               object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(keyboardWillHide:)
                                                 name:UIKeyboardWillHideNotification
                                               object:nil];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [[self navigationController] setToolbarHidden:YES animated:YES];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    
    // unregister for keyboard notifications while not visible.
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:UIKeyboardWillShowNotification
                                                  object:nil];
    
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:UIKeyboardWillHideNotification
                                                  object:nil];
}


- (void)keyboardWillShow:(NSNotification *)notification {
    // TODO: implement
//    CGRect frameBegin = [[[notification userInfo] objectForKey:UIKeyboardFrameBeginUserInfoKey] CGRectValue];
//    CGRect frameEnd = [[[notification userInfo] objectForKey:UIKeyboardFrameEndUserInfoKey] CGRectValue];
//    
//    XLog(@"frameBegin = %@", NSStringFromCGRect(frameBegin));
//    XLog(@"frameEnd = %@", NSStringFromCGRect(frameEnd)); 
}

- (void)keyboardWillHide:(NSNotification *)notification {
    // TODO: implement
//    CGRect frameBegin = [[[notification userInfo] objectForKey:UIKeyboardFrameBeginUserInfoKey] CGRectValue];
//    CGRect frameEnd = [[[notification userInfo] objectForKey:UIKeyboardFrameEndUserInfoKey] CGRectValue];
//    
//    XLog(@"frameBegin = %@", NSStringFromCGRect(frameBegin));
//    XLog(@"frameEnd = %@", NSStringFromCGRect(frameEnd));
}

- (void)valueChanged {
    // if we have a value and subparameters with required (and therefore default) values we have to add/remove these parameters
    for (OperationItemActionParameterValue *val in self.operationItemActionParameter.visiblePossibleValues) {
        if ([val.content isKindOfClass:[OperationItemActionParameter class]]) {
            OperationItemActionParameter *subParam = (OperationItemActionParameter *)val.content;
            OperationItemActionParameterComplexValue *parameterValue = self.operationItemActionParameter.parameterValue;
            if (subParam.isRequired && subParam.parameterValue.operationItemActionParameterValue) {
                if (!parameterValue.operationItemActionParameters) {
                    parameterValue.operationItemActionParameters = [[NSMutableArray alloc] init];
                }
                if (parameterValue.operationItemActionParameterValue) {
                    if (![parameterValue.operationItemActionParameters containsObject:subParam]) {
                        [parameterValue.operationItemActionParameters addObject:subParam];
                    }
                } else {
                    if ([parameterValue.operationItemActionParameters containsObject:subParam]) {
                        [parameterValue.operationItemActionParameters removeObject:subParam];
                    }
                }
            }
        }
    }
    
    // here we have to put the current parameter to the "parent" Parameter. The Controller which loads us is the delegate and therefore our parent controller
    if (self.delegate 
        && [self.delegate conformsToProtocol:@protocol(OperationItemActionParameterValuesViewControllerDelegate)]
        && [self.delegate respondsToSelector:@selector(valueChangedForOperationItemActionParameterValueSubOperationItemActionParameter:)]) {
        [self.delegate valueChangedForOperationItemActionParameterValueSubOperationItemActionParameter:self.operationItemActionParameter]; 
    }
    
    [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_OP_IAPV_CHANGED
                                                        object:self
                                                      userInfo:[NSDictionary dictionaryWithObject:[self operationItemActionParameter] forKey:kOperationItemActionParameter]];

    _doneButton.enabled = self.operationItemActionParameter.hasValidParameterValue;

    [self setInfoContent];
}

- (void)setInfoContent {
    OperationItemActionParameter *param = [self operationItemActionParameter];
    
    NSString *infoText;
    if (param.executionCommand) {
        infoText = param.executionCommand;
    } else {
        if (param.isRequired) {
            infoText = [Common localizedStringWithLocalisationPrefix:@"BaseOperationItemActionParameterValuesViewController.sectionInfoContent.1"];
        } else {
            infoText = [Common localizedStringWithLocalisationPrefix:@"BaseOperationItemActionParameterValuesViewController.sectionInfoContent.2"];
        }
    }
    
    self.sectionInfoContent = infoText;
    self.sectionInfoTitleLabel.text = [NSString stringWithFormat:
                                       [Common localizedStringWithLocalisationPrefix:@"BaseOperationItemActionParameterValuesViewController.sectionInfoTitleLabel.text"],
                                       [param name]];
}

- (void)endDialog {
    [[self view] endEditing:YES];
    [[self navigationController] popViewControllerAnimated:YES];
}

- (void)cancel:(id)sender {
    // get Backup
    self.operationItemActionParameter.parameterValue = _previousParameterValue;
    [self endDialog];
}

- (void)done:(id)sender {
    [self.operationItemActionParameter cleanValues];
    [self endDialog];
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
        if ([self.operationItemActionParameter.parameterValue.operationItemActionParameters containsObject:operationItemActionParameter]) {
            [self.operationItemActionParameter.parameterValue.operationItemActionParameters removeObject:operationItemActionParameter];
        }
    }
}

- (void)viewDidUnload {
    [super viewDidUnload];
    self.delegate = nil;
}

@end
