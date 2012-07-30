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

@class KeyedTextField;

@interface BaseFormFieldCell : BaseCustomCell<UITextFieldDelegate>

@property (nonatomic, weak) id<FormFieldCellDelegate> delegate;
@property (nonatomic, copy) NSString *validationExpression;
@property (nonatomic, weak) KeyedTextField *textField;
@property (nonatomic, weak) UILabel *label;

- (void)tapOut:(NSNotification *)notification;
- (void)cellIsSelected:(NSNotification *)notification;

@end
