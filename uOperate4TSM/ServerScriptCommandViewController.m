//
//  ServerScriptCommandViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerScriptCommandViewController.h"
#import "OperationItemActionParameter.h"
#import "UIView+Size.h"

@interface ServerScriptCommandViewController ()

@end

@implementation ServerScriptCommandViewController

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithOperationItemActionParameter:operationItemActionParameter];
    if (self) {
    
    }
    return self;
}

#pragma mark - UITextViewDelegate Functions
- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text {

//    if ([text isEqualToString:@"\n"]) {
//        return YES;
//    }
    
    if (!self.operationItemActionParameter.validationExpressions.count) {
        return YES;
    }
    
    NSString *newString = [self.textView.text stringByReplacingCharactersInRange:range withString:text];
    NSUInteger numberOfMatches = 0;
    
    for (NSString *expr in self.operationItemActionParameter.validationExpressions) {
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


#pragma - 

#pragma mark -
- (void)loadView {
    [super loadView];
    
    BOOL isModalInFormSheet = self.navigationController.modalPresentationStyle == UIModalPresentationFormSheet;
    CGFloat margin = 10.0f;
    
    if (isModalInFormSheet) {
        margin = 30.0f;
    }
    
    CGRect frame = CGRectMake(margin, margin,
                              self.contentView.frame.size.width - margin * 2,
                              300);
    
    UIFont *nonPropFont = [UIFont fontWithName:@"Courier" size:14];
    
    self.textView = [[UITextView alloc] initWithFrame:frame];
    self.textView.delegate = self;
    self.textView.backgroundColor = [[UTThemeManager sharedTheme] textFieldBackgroundColor];
    self.textView.textColor = [[UTThemeManager sharedTheme] textFieldTextColor];
    self.textView.autocorrectionType = UITextAutocorrectionTypeNo;
    self.textView.font = nonPropFont;
    
    self.textView.text = self.operationItemActionParameter.content;

    [self.contentView addSubview:self.textView];
//    self.contentView.contentSize = CGSizeMake(self.contentView.frame.size.width,
//                                              self.textView.frame.origin.y +
//                                              self.textView.frame.size.height);
}

- (void)dealloc {
    self.delegate = nil;
}


@end
