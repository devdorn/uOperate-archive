//
//  LabelSourceView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseCustomTableCell.h"
#import "FormFieldTableViewCellDelegate.h"


//#define vollistTextFieldCellHeight 56.0f

@interface VolListTextFieldCell : BaseCustomTableCell<UITextFieldDelegate> 

@property (nonatomic) NSInteger cellHeight;
@property (nonatomic, weak) IBOutlet UILabel *vollistLabel;
@property (nonatomic, weak) IBOutlet UITextField *textField;
@property (nonatomic, weak) id<FormFieldTableViewCellDelegate> delegate;

@end
