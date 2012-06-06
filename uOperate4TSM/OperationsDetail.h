//
//  OperationsDetail.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol OperationsDetail <NSObject>

+ (NSArray *)entitySortColumnTitles;
+ (NSArray *)sortDescriptorsforKey:(NSString *)key sortDirection:(SortDirection)sortDirection;
- (NSArray *)lableValueListFromObject;

@end
