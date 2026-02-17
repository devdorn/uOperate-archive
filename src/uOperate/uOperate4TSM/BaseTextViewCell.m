//
//  BaseTextViewCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "BaseTextViewCell.h"

@implementation BaseTextViewCell

- (NSString *)value {
    return self.textView.text;
}

- (void)setValue:(NSString *)value {
    self.textView.text = value;
}

- (void)tapOut:(NSNotification *)notification {
    if (!self.textView.isFirstResponder) {
        return;
    }
    
    UIGestureRecognizer *gestureRecognizer =  [[notification userInfo] objectForKey:kGlobalGestureRecognizer];
    CGPoint point = [gestureRecognizer locationInView:self.textView];
    
    if (!CGRectContainsPoint(self.textView.frame, point)) {
       
        if ([self textViewShouldEndEditing:self.textView]) {
            [self endEditing:YES];
        }
    }
}

- (void)cellIsSelected:(NSNotification *)notification {
    //    NSIndexPath *indexPath =  [[notification userInfo] objectForKey:kSelectedCellIndexPath];
    //    UITableView *tableView =  [[notification userInfo] objectForKey:kSelectedCellTableView];
}


#pragma mark - UITextViewDelegate Functions
// Sample for Number Validation :
// http://stackoverflow.com/questions/9344159/validate-numeric-input-to-uitextfield-as-the-user-enters-input

- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text {
    // to improvise the "done button" we don't alow return key. Instead we hide the keyboard on return
    if ([text isEqualToString:@"\n"]) {
        [textView resignFirstResponder];
        return NO;
    }
    
    if (!self.validationExpressions.count) {
        return YES;
    }
    
    NSString *newString = [self.textView.text stringByReplacingCharactersInRange:range withString:text];
    NSUInteger numberOfMatches = 0;
    
    for (NSString *expr in self.validationExpressions) {
        NSError *error = nil;
        NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:expr
                                                                               options:NSRegularExpressionCaseInsensitive
                                                                                 error:&error];

        if (error) {
            XLog(@"Error in Regex: %@", error.localizedDescription);
            textView.text = @"Error in Regex";
        }
        
        numberOfMatches = [regex numberOfMatchesInString:newString
                                                 options:0
                                                   range:NSMakeRange(0, [newString length])];
        if (numberOfMatches > 0) {
            break;
        }
    }

    BOOL valid = numberOfMatches > 0;
    
    if (valid) {
        textView.textColor = [[UTThemeManager sharedTheme] textFieldTextColor];
    } else {
        textView.textColor = [[UTThemeManager sharedTheme] errorColor];
    }
    
    return YES;
}


- (BOOL)textViewShouldEndEditing:(UITextView *)textView {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(TextViewCellDelegate)]) {
        return [self.delegate textViewShouldEndEditing:self];
    }
    return YES;
}

- (void)textViewDidBeginEditing:(UITextView *)textView {
    if (self.delegate &&
        [self.delegate conformsToProtocol:@protocol(TextViewCellDelegate)]
        && [self.delegate respondsToSelector:@selector(textViewIsEditing:)]) {
        [self.delegate textViewIsEditing:YES];
    }
}

- (void)textViewDidEndEditing:(UITextView *)textView {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(TextViewCellDelegate)]
        && [self.delegate respondsToSelector:@selector(textViewIsEditing:)]) {
        [self.delegate textViewIsEditing:NO];
    }
}

#pragma - TextView Delegate Methods
- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self initialize];
    }
    return self;
}
- (void)awakeFromNib {
    [super awakeFromNib];
    [self initialize];
}

- (void)initialize {
    self.textView.delegate = self;
    self.textView.backgroundColor = [[UTThemeManager sharedTheme] textFieldBackgroundColor];
    self.textView.textColor = [[UTThemeManager sharedTheme] textFieldTextColor];
    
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

- (void)layoutSubviews {
    [super layoutSubviews];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    self.textView = nil;
    self.delegate = nil;
}

@end
