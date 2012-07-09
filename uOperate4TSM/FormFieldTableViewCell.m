//
//  NumericSelectViewCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "FormFieldTableViewCell.h"

@implementation FormFieldTableViewCell
@synthesize textField;
@synthesize delegate = _delegate;
@synthesize validationExpression = _validationExpression;

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        _cellBackgroundColor = self.backgroundColor;
    }
    return self;
}

- (NSString *)rawValue {
    return self.value;
}

- (void)setRawValue:(NSString *)rawValue {
    self.value = rawValue;
}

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
    
    if (numberOfMatches > 0) {
        self.backgroundColor = _cellBackgroundColor;  
    } else {
        self.backgroundColor = [UIColor redColor];
    }
    
    return YES;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.textField.delegate = self;
//    [self.textField becomeFirstResponder];
    
    // save color and Backgroundview for later use (validation)
    self.backgroundColor = [UIColor clearColor];
    _cellBackgroundColor = self.backgroundColor;

    // can't restore backgroundview, we need it for coloring the cell
//    self.backgroundView = nil;
    
    // we need to know when taped outside
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(tapOut:) 
                                                 name:NOTIFICATION_GLOBAL_TAP
                                               object:self.window];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    self.delegate = nil;
}

@end
