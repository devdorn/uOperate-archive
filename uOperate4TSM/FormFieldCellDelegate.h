//
//  FormFieldCellDelegate.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class KeyedTextField;

@protocol FormFieldCellDelegate <NSObject>
- (BOOL)textFieldShouldReturn:(KeyedTextField *)textField;
@optional
- (void)formFieldIsEditing:(BOOL)isEditing;
@end

