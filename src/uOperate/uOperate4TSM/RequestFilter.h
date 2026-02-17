//
//  RequestFilter.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface RequestFilter : NSObject<NSCopying>

@property (nonatomic) NSUInteger pageSize;
@property (nonatomic) NSUInteger pageIndex;
@property (nonatomic) SortDirection sortDirection;
@property (nonatomic, strong) NSMutableDictionary *filter;
@property (nonatomic, copy) NSString *orderBy;

@end
