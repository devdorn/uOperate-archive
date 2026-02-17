//
//  SoftwareVersionRange.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 03.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface SoftwareVersionRange : NSObject <NSCopying, NSCoding>

@property (nonatomic, copy) NSString *minVersion;
@property (nonatomic, copy) NSString *maxVersion;

- (id)initWithMinVersion:(NSString *)minVersion andMaxVersion:(NSString *)maxVersion;
- (id)initWithMinVersion:(NSString *)minVersion;
+ (NSString *)adjustVersionString:(NSString*)input;
+ (SoftwareVersionRange *)versionRangeForArray:(NSArray *)rangeArray;
+ (BOOL)isVersion:(NSString *)version inSoftwareVersionRange:(SoftwareVersionRange * )range;

@end
