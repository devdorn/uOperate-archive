//
//  NumericSelectViewCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol NumericCellDelegate <NSObject>

- (BOOL)numericFieldShouldReturnWithNumber:(NSNumber *)number;

@end

@interface NumericSelectViewCell : UITableViewCell<UITextFieldDelegate>

@property (nonatomic, weak) IBOutlet UITextField *numericTextField;
@property (nonatomic, weak) id<NumericCellDelegate> delegate;

- (NSNumber *)value;
- (void)setValue:(NSNumber *)value;

+ (NSNumber *)numberWithString:(NSString *)string;

@end
