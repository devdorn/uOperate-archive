//
//  BaseFormFieldCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseFormFieldCell.h"

@implementation BaseFormFieldCell

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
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

- (void)cellIsSelected:(NSNotification *)notification {
//    NSIndexPath *indexPath =  [[notification userInfo] objectForKey:kSelectedCellIndexPath];
//    UITableView *tableView =  [[notification userInfo] objectForKey:kSelectedCellTableView];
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
        return [self.delegate textFieldShouldReturn:self];
    }
    return YES;
}

- (void)textFieldDidBeginEditing:(UITextField *)textField {
    if (self.delegate &&
        [self.delegate conformsToProtocol:@protocol(FormFieldCellDelegate)]
        && [self.delegate respondsToSelector:@selector(formFieldIsEditing:)]) {
        return [self.delegate formFieldIsEditing:YES];
    }
}

- (void)textFieldDidEndEditing:(UITextField *)textField {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(FormFieldCellDelegate)]
        && [self.delegate respondsToSelector:@selector(formFieldIsEditing:)]) {
        return [self.delegate formFieldIsEditing:NO];
    }
}

- (BOOL)textFieldShouldClear:(UITextField *)textField {
    [self.textField hideInputValidationVisualisation];
    return YES;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGSize labelSize = [_label sizeThatFits:CGSizeZero];
	labelSize.width = MIN(labelSize.width, _label.bounds.size.width);
    
	CGRect textFieldFrame = _textField.frame;
	textFieldFrame.origin.x = _label.frame.origin.x + MAX(97, labelSize.width) + 5;
	if (!_label.text.length)
		textFieldFrame.origin.x = _label.frame.origin.x;
	textFieldFrame.size.width = _textField.superview.frame.size.width - textFieldFrame.origin.x - _label.frame.origin.x;
	_textField.frame = textFieldFrame;
    
    
    self.textField.delegate = self;
    self.textField.leftViewMode = UITextFieldViewModeAlways;
    
    self.textField.backgroundColor = [[UTThemeManager sharedTheme]cellBackgroundColor];
    self.textField.textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
    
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
