//
//  LabelSourceView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "VolListTextFieldCell.h"

@implementation VolListTextFieldCell
@synthesize vollistLabel;
@synthesize cellHeight;
@synthesize textField;
@synthesize delegate = _delegate;

- (void)setRawValue:(NSString *)rawValue {
    NSArray *components = [rawValue componentsSeparatedByString:(@"=")];
    
    if (components.count == 2) {
        self.value = [components objectAtIndex:1];
    }
}

- (NSString *)value {
    if (!self.textField.text.length) {
        return nil;
    }
    return [NSString stringWithFormat:@"VOLList=%@", self.textField.text];
}

- (void)setValue:(NSString *)value {
    [[self textField] setText:value];
}

- (void)tapOut:(NSNotification *)notification {
    UIGestureRecognizer *gestureRecognizer =  [[notification userInfo] objectForKey:kGlobalGestureRecognizer];
    CGPoint point = [gestureRecognizer locationInView:self.textField];
    
    if (!CGRectContainsPoint([self.textField frame], point)) {
        [self textFieldShouldReturn:self.textField];
    }
}

#pragma mark - UITextFieldDelegate Functions

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(FormFieldTableViewCellDelegate)]) {
        return [self.delegate formFieldShouldReturnWithText:self.value];
    }
    return YES;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    self.textField.delegate = self;
    //    [self.textField becomeFirstResponder];
    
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
