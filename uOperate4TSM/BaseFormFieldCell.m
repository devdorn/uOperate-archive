//
//  BaseFormFieldCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseFormFieldCell.h"

@implementation BaseFormFieldCell
@synthesize delegate = _delegate;
@synthesize validationExpression = _validationExpression;
@synthesize originalBackgroundColor = _originalBackgroundColor;

- (void)tapOut:(NSNotification *)notification {
//    do something
}


#pragma mark - UITextFieldDelegate Functions

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(FormFieldCellDelegate)]) {
        return [self.delegate formFieldShouldReturnWithText:self.value];
    }
    return YES;
}

- (void)textFieldDidBeginEditing:(UITextField *)textField {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(FormFieldCellDelegate)]) {
        return [self.delegate formFieldIsEditing:YES];
    }
}

- (void)textFieldDidEndEditing:(UITextField *)textField {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(FormFieldCellDelegate)]) {
        return [self.delegate formFieldIsEditing:NO];
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];

    // save color and Backgroundview for later use (validation)
    self.originalBackgroundColor = self.backgroundColor;

    // we need to know when taped outside
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(tapOut:) 
                                                 name:NOTIFICATION_GLOBAL_TAP
                                               object:self.window];
}

- (void)dealloc {
    self.delegate = nil;
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


@end
