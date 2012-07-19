//
//  NumericSelectViewCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "FormFieldCell.h"

@implementation FormFieldCell
@synthesize textField;

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        
    }
    return self;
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
    
    if (numberOfMatches > 0) {
        self.backgroundColor = self.originalBackgroundColor;  
    } else {
        self.backgroundColor = [UIColor redColor];
    }
    
    return YES;
}

#pragma mark -
- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.textField.delegate = self;
    
    // save color and Backgroundview for later use (validation)
    self.backgroundColor = [UIColor clearColor];
    self.originalBackgroundColor = self.backgroundColor;
}

@end
