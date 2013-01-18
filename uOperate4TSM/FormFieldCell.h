//
//  NumericSelectViewCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseFormFieldCell.h"
#import "FormFieldCellDelegate.h"

@interface FormFieldCell : BaseFormFieldCell

@property (nonatomic, weak) IBOutlet UITextField *textField;
@property (nonatomic, weak) IBOutlet UILabel *label;

+ (CGFloat)rowHeight;
+ (NSString *)cellIdentifier;
+ (NSString *)nibName;

@end
