//
//  OperationsDetail.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol OperationsDetail <NSObject>

+ (NSArray *)returnEntitySortColumnTitles;
+ (NSArray *)returnBaseSortDescriptorsSortedAscending:(BOOL)ascending;
- (NSArray *)returnLableValueListFromObject;

@end
