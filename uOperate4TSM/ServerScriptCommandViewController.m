//
//  ServerScriptCommandViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerScriptCommandViewController.h"
#import "operationItemActionParameterValue.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterComplexValue.h"
#import "UIView+Size.h"

@implementation ServerScriptCommandViewController

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithOperationItemActionParameter:operationItemActionParameter];
    if (self) {
    
    }
    return self;
}

#pragma mark - Overrides
- (void)done:(id)sender {
    self.operationItemActionParameter.content = self.textView.text;
    [self valueChanged];
    [self endDialog];
}

#pragma mark - UITextViewDelegate Functions
- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text {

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


#pragma mark -
- (void)loadView {
    [super loadView];
    
    BOOL isModalInFormSheet = self.navigationController.modalPresentationStyle == UIModalPresentationFormSheet;
    CGFloat margin = 10.0f;
    
    if (isModalInFormSheet) {
        margin = 30.0f;
    }
    
    CGRect frame = CGRectMake(margin, margin,
                              self.contentView.width - margin * 2,
                              300);
   
    UIFont *nonPropFont = [UIFont fontWithName:@"Courier" size:14];
    
    self.textView = [[UITextView alloc] initWithFrame:frame];
    self.textView.delegate = self;
    self.textView.backgroundColor = [[UTThemeManager sharedTheme] textFieldBackgroundColor];
    self.textView.textColor = [[UTThemeManager sharedTheme] textFieldTextColor];
    self.textView.autocorrectionType = UITextAutocorrectionTypeNo;
    self.textView.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    self.textView.font = nonPropFont;

//    CGSize textSize = [self.operationItemActionParameter.content sizeWithFont:nonPropFont];
//    CGSize contentSize = CGSizeMake(self.contentView.width * 100, self.textView.height);
    
    self.textView.text = self.operationItemActionParameter.content;
//    XLog(@"Befor textView.contentsize = %@", NSStringFromCGSize(self.textView.contentSize));
//    XLog(@"contentSize = %@", NSStringFromCGSize(contentSize));
//    self.textView.contentSize = contentSize;
//    XLog(@"After textView.contentsize = %@", NSStringFromCGSize(self.textView.contentSize));        
    
    [self.contentView addSubview:self.textView];
}

- (void)dealloc {
    self.delegate = nil;
}


@end
