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

@class KeyedTextField;

@interface FormFieldCell : BaseFormFieldCell

@property (nonatomic, weak) IBOutlet KeyedTextField *textField;
@property (nonatomic, weak) IBOutlet UILabel *label;

@end
