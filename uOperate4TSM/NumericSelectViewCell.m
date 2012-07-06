//
//  NumericSelectViewCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "NumericSelectViewCell.h"

@implementation NumericSelectViewCell
@synthesize numericTextField;
@synthesize delegate = _delegate;

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
    }
    return self;
}

- (NSString *)numberText {
    return [[self numericTextField] text];
}

- (NSNumber *)value {
    return [NumericSelectViewCell numberWithString:[self numberText]];
}

- (void)setValue:(NSNumber *)value {
    [[self numericTextField] setText:[value stringValue]];
}

#pragma mark - UITextFieldDelegate Functions

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(NumericCellDelegate)]) {
        return [self.delegate numericFieldShouldReturnWithNumber:self.value];
    }
    return YES;
}

// http://stackoverflow.com/questions/9344159/validate-numeric-input-to-uitextfield-as-the-user-enters-input
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    NSString *newString = [self.numericTextField.text stringByReplacingCharactersInRange:range withString:string];
    NSString *expression = @"^([0-9]+)?$";
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:expression 
                                                                           options:NSRegularExpressionCaseInsensitive 
                                                                             error:nil];
    NSUInteger numberOfMatches = [regex numberOfMatchesInString:newString
                                                        options:0
                                                          range:NSMakeRange(0, [newString length])];        
    return (numberOfMatches > 0);
 }


+ (NSNumber *)numberWithString:(NSString *)string {
    NSNumberFormatter * f = [[NSNumberFormatter alloc] init];
    return [f numberFromString:string];
}


- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.numericTextField.delegate = self;
    [self.numericTextField becomeFirstResponder];
    self.backgroundColor = [UIColor clearColor];
    self.backgroundView = nil;
}

@end
