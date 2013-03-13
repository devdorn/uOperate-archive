//
//  RegexTestViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface RegexTestViewController : UIViewController<UITextFieldDelegate>

@property (weak, nonatomic) IBOutlet UITextView *regexView;
@property (weak, nonatomic) IBOutlet UITextField *testValueTextField;
@property (weak, nonatomic) IBOutlet UIButton *testActionButton;
- (IBAction)TestAction:(id)sender;

@end
