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
@synthesize textField = _textField;

- (NSString *)value {
    return self.textField.text;
}

- (void)setValue:(NSString *)value {
    [[self textField] setText:value];
}

- (void)tapOut:(NSNotification *)notification {
    UIGestureRecognizer *gestureRecognizer =  [[notification userInfo] objectForKey:kGlobalGestureRecognizer];
    CGPoint point = [gestureRecognizer locationInView:self.textField];
    
    if (!CGRectContainsPoint([self.textField frame], point)) {
        if (self.textField.isEditing) {
            [self textFieldShouldReturn:self.textField];            
        }
    }
}

#pragma mark - UITextFieldDelegate Functions
// Sample for Number Validation : 
// http://stackoverflow.com/questions/9344159/validate-numeric-input-to-uitextfield-as-the-user-enters-input

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    
    if (!self.validationExpression.length) {
        return YES;
    }
    
    NSString *newString = [self.textField.text stringByReplacingCharactersInRange:range withString:string];
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:self.validationExpression 
                                                                           options:NSRegularExpressionCaseInsensitive 
                                                                             error:nil];
    NSUInteger numberOfMatches = [regex numberOfMatchesInString:newString
                                                        options:0
                                                          range:NSMakeRange(0, [newString length])];        
    
    BOOL valid = numberOfMatches > 0;
    
    if (newString.length) {
        [self.textField showInputValidationVisualisationWithResult:valid];    
    } else {
        [self.textField hideInputValidationVisualisation];
    }
    
    return YES;
}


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

    self.textField.delegate = self;
    self.textField.leftViewMode = UITextFieldViewModeAlways;
    self.backgroundColor = [UIColor clearColor];
    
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
