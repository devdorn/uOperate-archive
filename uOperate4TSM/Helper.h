//
//  Helper.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface Helper : NSObject

+ (UIImage *)convertImageToGrayScale:(UIImage *)image;
+ (NSString *)converToString:(id)object;
+ (BOOL)isIPad;

@end
