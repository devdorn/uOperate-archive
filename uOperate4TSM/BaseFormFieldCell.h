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

@interface BaseFormFieldCell : BaseCustomCell

@property (nonatomic, weak) id<FormFieldCellDelegate> delegate;
@property (nonatomic, copy) NSString *validationExpression;
@property (nonatomic, strong) UIColor *originalBackgroundColor;

- (void)tapOut:(NSNotification *)notification;

@end
