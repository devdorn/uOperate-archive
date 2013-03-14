//
//  RegexTestViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "RegexTestViewController.h"

@interface RegexTestViewController ()

@end

@implementation RegexTestViewController

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];

    UIView *backgroundView = [[UTThemeManager sharedTheme] contentBackgroundView];
    [self.view addSubview:backgroundView];
    [self.view sendSubviewToBack:backgroundView];

    [[UTThemeManager sharedTheme]setColorsForButtonStates:self.testActionButton];
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    
    if (!self.regexView.text) {
        return YES;
    }
    
    NSString *newString = [textField.text stringByReplacingCharactersInRange:range withString:string];
    NSUInteger numberOfMatches = 0;
    
    NSError *error = nil;
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:self.regexView.text
                                                                           options:NSRegularExpressionCaseInsensitive
                                                                             error:&error];
    if (error) {

        UIAlertView *alert = [UIAlertView alertViewWithTitle:@"Error" message:[error localizedDescription] cancelButtonTitle:nil otherButtonTitles:@[@"Ok"] onDismiss:^(int buttonIndex) {
        } onCancel:^{
        }];
        [alert show];
        return YES;
    }
    
    numberOfMatches = [regex numberOfMatchesInString:newString
                                             options:0
                                               range:NSMakeRange(0, [newString length])];
    
    BOOL valid = numberOfMatches > 0;
    
    if (valid) {
        textField.textColor = [[UTThemeManager sharedTheme] textFieldTextColor];
    } else {
        textField.textColor = [[UTThemeManager sharedTheme] errorColor];
    }
    
    return YES;
}

- (IBAction)TestAction:(id)sender {
    NSError *error = nil;
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:self.regexView.text
                                                                           options:NSRegularExpressionCaseInsensitive
                                                                             error:&error];
    
    if (error) {
        [UIAlertView alertViewWithTitle:@"Error" message:[error localizedDescription] cancelButtonTitle:nil otherButtonTitles:@[@"Ok"] onDismiss:^(int buttonIndex) {
        } onCancel:^{
        }];
    }
    
    NSUInteger numberOfMatches = [regex numberOfMatchesInString:self.testValueTextField.text
                                             options:0
                                               range:NSMakeRange(0, [self.testValueTextField.text length])];
    
    BOOL valid = numberOfMatches > 0;
    
    NSString *message = (valid) ? @"Valid!" : @"NOT valid!";
    UIAlertView *alert = [UIAlertView alertViewWithTitle:@"Result" message:message cancelButtonTitle:nil otherButtonTitles:@[@"Ok"] onDismiss:^(int buttonIndex) {
    } onCancel:^{
    }];
    
    [alert show];
}

- (void)viewDidUnload {
    [self setRegexView:nil];
    [self setTestValueTextField:nil];
    [self setTestActionButton:nil];
    [super viewDidUnload];
}

@end
