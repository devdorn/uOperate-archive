//
//  LabelSourceView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseFormFieldCell.h"
#import "FormFieldCellDelegate.h"

@class KeyedTextField;

@interface VolListTextFieldCell : BaseFormFieldCell <UITextFieldDelegate> 

@property (nonatomic, weak) IBOutlet UILabel *label;
@property (nonatomic, weak) IBOutlet KeyedTextField *textField;
@property (nonatomic, weak) IBOutlet UILabel *formatDescription;

@end
