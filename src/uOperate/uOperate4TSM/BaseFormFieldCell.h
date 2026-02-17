//
//  BaseFormFieldCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "FormFieldCellDelegate.h"
#import "BaseCustomCell.h"

@interface BaseFormFieldCell : BaseCustomCell<UITextFieldDelegate>

@property (nonatomic, weak) id<FormFieldCellDelegate> delegate;
@property (nonatomic, strong) NSArray *validationExpressions;
@property (nonatomic, weak) UITextField *textField;
@property (nonatomic, weak) UILabel *label;

- (void)tapOut:(NSNotification *)notification;
- (void)cellIsSelected:(NSNotification *)notification;

@end
