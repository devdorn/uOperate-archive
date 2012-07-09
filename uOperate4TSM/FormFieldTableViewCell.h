//
//  NumericSelectViewCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseCustomTableCell.h"

@protocol FormFieldTableViewCellDelegate <NSObject>
- (BOOL)formFieldShouldReturnWithText:(NSString *)number;
@end

@interface FormFieldTableViewCell : BaseCustomTableCell<UITextFieldDelegate> {
    UIColor *_cellBackgroundColor;
}

@property (nonatomic, weak) IBOutlet UITextField *textField;
@property (nonatomic, weak) id<FormFieldTableViewCellDelegate> delegate;
@property (nonatomic, copy) NSString *validationExpression;

@end
