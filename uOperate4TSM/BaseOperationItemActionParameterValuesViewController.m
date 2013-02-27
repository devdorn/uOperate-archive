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
        self.title = self.operationItemActionParameter.name;

        // save value in case of "cancel"
        _previousParameterValue = [operationItemActionParameter.parameterValue copy];
    }
    return self;
}

- (void)loadView {
    [super loadView];
    _cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel
                                                                  target:self
                                                                  action:@selector(cancel:)];
    _cancelButton.accessibilityLabel = @"Cancel editing parameter values";
    [[self navigationItem] setLeftBarButtonItem:_cancelButton animated:YES];
    
    _doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                target:self
                                                                action:@selector(done:)];
    _doneButton.accessibilityLabel = @"Done editing parameter values";
    
    _doneButton.enabled = YES;// self.operationItemActionParameter.hasValidParameterValue;
    
    [[self navigationItem] setRightBarButtonItem:_doneButton animated:YES];
 }

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self setInfoContent];

    // register for keyboard notifications
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(resizeViewForKeyboard:)
                                                 name:UIKeyboardWillShowNotification
                                               object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(resizeViewForKeyboard:)
                                                 name:UIKeyboardWillHideNotification
                                               object:nil];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [[self navigationController] setToolbarHidden:YES animated:YES];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    
    // unregister  notifications while not visible.
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


#pragma mark - Keyboard Notification methods

- (void)resizeViewForKeyboard:(NSNotification *)notification {
    [Common resizeScrollView:self.contentView onController:self forKeyboardNotification:notification];
}

#pragma -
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
    if (self.parentDelegate 
        && [self.parentDelegate conformsToProtocol:@protocol(OperationItemActionParameterValuesViewControllerParentDelegate)]
        && [self.parentDelegate respondsToSelector:@selector(valueChangedForOperationItemActionParameterValueSubOperationItemActionParameter:)]) {
        [self.parentDelegate valueChangedForOperationItemActionParameterValueSubOperationItemActionParameter:self.operationItemActionParameter]; 
    }
    
    [[NSNotificationCenter defaultCenter] postNotificationName:NOTIFICATION_OP_IAPV_CHANGED
                                                        object:self
                                                      userInfo:[NSDictionary dictionaryWithObject:[self operationItemActionParameter] forKey:kOperationItemActionParameter]];

    
    // TODO: Validation ok at this point?!
    if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(OperationItemActionParameterValuesViewControllerDelegate)]
        && [self.delegate respondsToSelector:@selector(evaluateOperationItemActionParameterWithChangedParameter:)]) {
        [self.delegate evaluateOperationItemActionParameterWithChangedParameter:self.operationItemActionParameter];
    }
    
    // TODO: handle done-Button!
    //    _doneButton.enabled = self.operationItemActionParameter.hasValidParameterValue;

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
    self.operationItemActionParameter.validParameterValue = YES;
    [self endDialog];
}

- (void)done:(id)sender {
    // TODO: handle validtaion / Done button!
//    if (self.operationItemActionParameter.hasValidParameterValue) {
        [self endDialog];
//    }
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

- (void)dealloc {
    self.delegate = nil;
    self.parentDelegate = nil;
}

@end
