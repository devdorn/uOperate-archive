//
//  FormFieldCellDelegate.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol FormFieldCellDelegate <NSObject>
- (BOOL)formFieldShouldReturnWithText:(NSString *)text;
- (void)formFieldIsEditing:(BOOL)isEditing;

@end

