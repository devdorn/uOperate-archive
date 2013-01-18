//
//  BaseTextViewCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseCustomCell.h"

@class BaseTextViewCell;

@protocol TextViewCellDelegate <NSObject>
- (BOOL)textViewShouldEndEditing:(BaseTextViewCell *)textViewCell;
@optional
- (void)textViewIsEditing:(BOOL)isEditing;
@end

@interface BaseTextViewCell : BaseCustomCell<UITextViewDelegate>

@property (nonatomic, weak) id<TextViewCellDelegate> delegate;
@property (nonatomic, strong) NSArray *validationExpressions;
@property (nonatomic, weak) UITextView *textView;

- (void)tapOut:(NSNotification *)notification;
- (void)cellIsSelected:(NSNotification *)notification;

@end
