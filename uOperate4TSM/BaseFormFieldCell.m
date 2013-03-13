//
//  BaseFormFieldCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseFormFieldCell.h"

#define MARGIN 10.0f;

@implementation BaseFormFieldCell

- (NSString *)value {
    return self.textField.text;
}

- (void)setValue:(NSString *)value {
    [[self textField] setText:value];
}

- (void)tapOut:(NSNotification *)notification {
    if (!self.textField.isEditing) {
        return;
    }
    
    UIGestureRecognizer *gestureRecognizer =  [[notification userInfo] objectForKey:kGlobalGestureRecognizer];
    CGPoint point = [gestureRecognizer locationInView:self.textField];
    
    if (!CGRectContainsPoint([self.textField frame], point)) {
        if ([self textFieldShouldReturn:self.textField]) {
            [self.textField endEditing:YES];
        }
    }
}

- (void)cellIsSelected:(NSNotification *)notification {
//    NSIndexPath *indexPath =  [[notification userInfo] objectForKey:kSelectedCellIndexPath];
//    UITableView *tableView =  [[notification userInfo] objectForKey:kSelectedCellTableView];
}


#pragma mark - UITextFieldDelegate Functions
// Sample for Number Validation : 
// http://stackoverflow.com/questions/9344159/validate-numeric-input-to-uitextfield-as-the-user-enters-input

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    
    if (!self.validationExpressions.count) {
        return YES;
    }
    
    NSString *newString = [self.textField.text stringByReplacingCharactersInRange:range withString:string];
    NSUInteger numberOfMatches = 0;
    
    for (NSString *expr in self.validationExpressions) {
        NSError *error = nil;
        NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:expr
                                                                               options:NSRegularExpressionCaseInsensitive
                                                                                 error:&error];

        
        if (error) {
            XLog(@"Error in Regex: %@", error.localizedDescription);
            textField.text = @"Error in Regex.";
        }
        
        numberOfMatches = [regex numberOfMatchesInString:newString
                                                            options:0
                                                              range:NSMakeRange(0, [newString length])];
        if (numberOfMatches > 0) {
            break;
        }
    }
    
    BOOL valid = numberOfMatches > 0;

// mabybe to much!
//    if (newString.length) {
//        [self.textField showInputValidationVisualisationWithResult:valid];    
//    } else {
//        [self.textField hideInputValidationVisualisation];
//    }
    
    if (valid) {
        textField.textColor = [[UTThemeManager sharedTheme] textFieldTextColor];
    } else {
        textField.textColor = [[UTThemeManager sharedTheme] errorColor];
    }
    
    return YES;
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    BOOL result = YES;
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(FormFieldCellDelegate)]) {
        result =  [self.delegate textFieldShouldReturn:self];
    }
    return result;
}

- (void)textFieldDidBeginEditing:(UITextField *)textField {
    if (self.delegate &&
        [self.delegate conformsToProtocol:@protocol(FormFieldCellDelegate)]
        && [self.delegate respondsToSelector:@selector(formFieldIsEditing:)]) {
        [self.delegate formFieldIsEditing:YES];
    }
}

- (void)textFieldDidEndEditing:(UITextField *)textField {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(FormFieldCellDelegate)]
        && [self.delegate respondsToSelector:@selector(formFieldIsEditing:)]) {
        [self.delegate formFieldIsEditing:NO];
    }
}

- (BOOL)textFieldShouldClear:(UITextField *)textField {
    [self.textField hideInputValidationVisualisation];
    return YES;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.textField.delegate = self;
    
    CGSize labelSize = [_label sizeThatFits:CGSizeZero];
	labelSize.width = MIN(labelSize.width, _label.bounds.size.width);
    
	CGRect textFieldFrame = _textField.frame;
	textFieldFrame.origin.x = _label.frame.origin.x + MAX(97, labelSize.width) + MARGIN;
	if (!_label.text.length)
		textFieldFrame.origin.x = _label.frame.origin.x;
    
	textFieldFrame.size.width = _textField.superview.frame.size.width - textFieldFrame.origin.x - _label.frame.origin.x;
	_textField.frame = textFieldFrame;
    
    self.textField.leftViewMode = UITextFieldViewModeAlways;
    self.label.textColor = [[UTThemeManager sharedTheme] cellLabelTextColor];
   
    // we need to know when taped outside
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(tapOut:) 
                                                 name:NOTIFICATION_GLOBAL_TAP
                                               object:self.window];
    
    // we need to know when another cell is selected
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(cellIsSelected:)
                                                 name:NOTIFICATION_CELL_SELECTED
                                               object:nil];
}

- (void)dealloc {
    self.delegate = nil;
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


@end
