//
//  RequestFilter.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "RequestFilter.h"

@implementation RequestFilter

#pragma mark NSCopying protocoll
- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    if (copy) {
        [copy setPageSize:self.pageSize];
        [copy setPageIndex:self.pageIndex];
        [copy setSortDirection:self.sortDirection];
        [copy setOrderBy:self.orderBy];
        [copy setFilter:[[NSMutableDictionary alloc] initWithDictionary:self.filter copyItems:YES]];
    }
    return copy;
}

@end
