//
//  OperationsDetail.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol OperationsDetail <NSObject>
@optional
+ (NSArray *)entitySortColumnTitles;
@required
+ (NSArray *)sortDescriptorsforKey:(NSString *)key sortDirection:(SortDirection)sortDirection;
- (NSArray *)lableValueListFromObject;
- (NSString *)title;
- (void)setTitel:(NSString *)titel;

@end

@interface OperationsDetail : NSObject<OperationsDetail>
@end