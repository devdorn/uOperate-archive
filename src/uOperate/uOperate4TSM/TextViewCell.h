//
//  TextViewCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseTextViewCell.h"

@interface TextViewCell : BaseTextViewCell

@property (nonatomic, weak) IBOutlet UITextView *textView;

+ (CGFloat)rowHeight;
+ (NSString *)cellIdentifier;
+ (NSString *)nibName;

@end
