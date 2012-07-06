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

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
    }
    return self;
}

- (id)value {
    return self.textField.text;
}

- (void)setValue:(id)value {
    [[self textField] setText:value];
}

#pragma mark - UITextFieldDelegate Functions

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(FormFieldTableViewCellDelegate)]) {
        return [self.delegate formFieldShouldReturnWithText:self.value];
    }
    return YES;
}

// http://stackoverflow.com/questions/9344159/validate-numeric-input-to-uitextfield-as-the-user-enters-input
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    NSString *newString = [self.textField.text stringByReplacingCharactersInRange:range withString:string];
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
    self.textField.delegate = self;
    [self.textField becomeFirstResponder];
    self.backgroundColor = [UIColor clearColor];
    self.backgroundView = nil;
}

@end
