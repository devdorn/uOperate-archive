//
//  OperationsDetail.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol OperationItemDetail <NSObject>
@optional
+ (NSArray *)entitySortColumnTitles;
@required
+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection;
- (NSArray *)lableValueListFromObject;
- (NSString *)title;
- (void)setTitel:(NSString *)titel;

@end

@interface OperationItemDetail : NSObject<OperationItemDetail>
@end