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

@interface FormFieldCell : BaseFormFieldCell<UITextFieldDelegate> {
    UIColor *_cellBackgroundColor;
}

@property (nonatomic, weak) IBOutlet UITextField *textField;
@property (nonatomic, weak) id<FormFieldCellDelegate> delegate;
@property (nonatomic, copy) NSString *validationExpression;

@end
