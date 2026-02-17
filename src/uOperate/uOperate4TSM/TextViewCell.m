//
//  TextViewCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TextViewCell.h"

@implementation TextViewCell


+ (CGFloat)rowHeight {
    return 80.0;
}

+ (NSString *)cellIdentifier {
    return @"TextViewCell";
}

+ (NSString *)nibName {
    return @"TextViewCell";
}

@end
