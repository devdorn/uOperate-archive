//
//  SoftwareVersionRange.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 03.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "SoftwareVersionRange.h"

#define MAX_VERSION @"99.99.99"

@implementation SoftwareVersionRange
@synthesize minVersion = _minVersion, maxVersion = _maxVersion;

- (id)initWithMinVersion:(NSString *)minVersion andMaxVersion:(NSString *)maxVersion {
    self = [super init];
    
    if (self) {
        _minVersion = [SoftwareVersionRange adjustVersionString:minVersion];
        _maxVersion = [SoftwareVersionRange adjustVersionString:maxVersion];
    }
    
    return self;
}

- (id)initWithMinVersion:(NSString *)minVersion {
    return [self initWithMinVersion:minVersion andMaxVersion:MAX_VERSION];
}

- (id)init {
    return [self initWithMinVersion:@"00"];
}

#pragma mark - NSCoding

- (void)encodeWithCoder:(NSCoder *)encoder {
    [encoder encodeObject:self.minVersion forKey:@"minVersion"];
    [encoder encodeObject:self.maxVersion forKey:@"maxVersion"];
}

- (id)initWithCoder:(NSCoder *)decoder {
    if((self = [super init])) {
        self.minVersion = [decoder decodeObjectForKey:@"minVersion"];
        self.maxVersion = [decoder decodeObjectForKey:@"maxVersion"];
    }
    return self;
}

#pragma mark - NSCopying

- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        // Set primitives
        [copy setMinVersion:self.minVersion];
        [copy setMaxVersion:self.maxVersion];
    }
    return copy;
}

#pragma mark -

+ (NSString *)adjustVersionString:(NSString*)input {
    NSString *result = @"";

    NSMutableArray *digits = [[NSMutableArray alloc] init];

    NSArray *parts = [input componentsSeparatedByString:@"."];
    for (NSString *s in parts) {
        [digits addObject:[NSNumber numberWithInt:[s intValue]]];
    }

    while (digits.count < 3) {
        [digits addObject:[NSNumber numberWithInt:0]];
    }
    
    NSString *formatString = @"%02d.%02d.%02d";
    result = [NSString stringWithFormat:formatString,
                                          [[digits objectAtIndex:0] intValue],
                                          [[digits objectAtIndex:1] intValue],
                                          [[digits objectAtIndex:2] intValue]];
    
//    XLog(@"Version:%@", result);
    return result;
}

+ (SoftwareVersionRange *)versionRangeForArray:(NSArray *)rangeArray {
    SoftwareVersionRange *versionRange;
    if (!rangeArray || rangeArray.count != 2) {
        if (rangeArray.count == 1) {
            // only min is given
            versionRange = [[SoftwareVersionRange alloc] initWithMinVersion:[rangeArray objectAtIndex:0]];
        }else {
            versionRange = [[SoftwareVersionRange alloc] init];
        }
    } else {
        versionRange = [[SoftwareVersionRange alloc] initWithMinVersion:[rangeArray objectAtIndex:0] 
                                                          andMaxVersion:[rangeArray objectAtIndex:1]];
    }
    return versionRange;
}

+ (BOOL)isVersion:(NSString *)version inSoftwareVersionRange:(SoftwareVersionRange * )range {
    if (!range) {
        return YES;
    }
    
    // (result == NSOrderedAscending) // version < range...
    // (result == NSOrderedDescending) // version > range...
    // (result == NSOrderedSame) // version == range.range...

    BOOL isGreaterThenOrEqual;
    BOOL isLessThenOrEqual;
    NSComparisonResult result;
    
    result = [version compare:range.minVersion];
    isGreaterThenOrEqual = (result == NSOrderedDescending || result == NSOrderedSame);

    result = [version compare:range.maxVersion];
    isLessThenOrEqual = (result == NSOrderedAscending || result == NSOrderedSame);
    
//    XLog(@"version(%@) >= range.minVersion(%@) = %d && version <= range.maxVersion(%@) = %d", 
//         version, range.minVersion, isGreaterThenOrEqual, range.maxVersion, isLessThenOrEqual);

    return (isGreaterThenOrEqual && isLessThenOrEqual);
}

#pragma mark -

- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:[SoftwareVersionRange class]]) {
        return NO;
    }
    SoftwareVersionRange *val = object;
    
    BOOL result = [self.minVersion isEqualToString:val.minVersion];
    result &= [self.maxVersion isEqualToString:val.maxVersion];
    return result;
}

- (NSString *)description {
    return [NSString stringWithFormat: @"minVersion = %@\nmaxVersion = %@", self.minVersion, self.maxVersion];
}

@end
