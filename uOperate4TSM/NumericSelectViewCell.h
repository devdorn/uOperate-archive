//
//  NumericSelectViewCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface NumericSelectViewCell : UITableViewCell

@property (weak, nonatomic) IBOutlet UITextField *numericTextField;
- (NSNumber *)value;
- (void)setValue:(NSNumber *)value;

+ (NSNumber *)numberWithString:(NSString *)string;

@end
