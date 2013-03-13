//
//  BaseTsmSchedule.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseTsmSchedule.h"

@implementation BaseTsmSchedule

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"scheduleName" andLabel:@"Schedule Name"],
                              [[KeyLabelValue alloc] initWithKey:@"startDate" andLabel:@"Start date"],
                              [[KeyLabelValue alloc] initWithKey:@"startTime" andLabel:@"Start time"],
                              [[KeyLabelValue alloc] initWithKey:@"duration" andLabel:@"Duration"],
                              [[KeyLabelValue alloc] initWithKey:@"period" andLabel:@"Period"],
                              [[KeyLabelValue alloc] initWithKey:@"dayOfWeek" andLabel:@"Day of Week"],
                              nil];
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    [result addObject:currentDescriptor];
    
    return result;
}

- (NSString *)title {
    return self.scheduleName;
}

- (NSString *)startDateAsString {
    return [Common getDatePortionFromDate:self.startDate];
}

- (NSString *)startTimeAsString {
    return [Common getTimePortionFromDate:self.startTime];
}

- (NSString *)expirationDateAsString {
    NSString *result = [Common getDatePortionFromDate:self.expiration];
    if ([Common string:result isEqualToString:@"01/01/0001"]) {
        return @"NEVER";
    }
    return result;
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Schedule Name" andValue:self.scheduleName],
                              [[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.scheduleDescription],
                              [[KeyLabelValue alloc]initWithLabel:@"Priority" andValue:[NSNumber numberWithInt:self.priority]],
                              [[KeyLabelValue alloc]initWithLabel:@"Start date" andValue:self.startDateAsString],
                              [[KeyLabelValue alloc]initWithLabel:@"Start time" andValue:self.startTimeAsString],
                              [[KeyLabelValue alloc]initWithLabel:@"Duration" andValue:[NSNumber numberWithInt:self.duration]],
                              [[KeyLabelValue alloc]initWithLabel:@"Duration units" andValue:self.durationUnits],
                              [[KeyLabelValue alloc]initWithLabel:@"Period" andValue:[NSNumber numberWithInt:self.period]],
                              [[KeyLabelValue alloc]initWithLabel:@"Period units" andValue:self.periodUnits],
                              [[KeyLabelValue alloc]initWithLabel:@"Day of Week" andValue:self.dayOfWeek],
                              [[KeyLabelValue alloc]initWithLabel:@"Expiration" andValue:self.expirationDateAsString],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Managing profil" andValue:self.profile],
                              [[KeyLabelValue alloc]initWithLabel:@"Schedule Style" andValue:self.scheduleStyle],
                              [[KeyLabelValue alloc]initWithLabel:@"Month" andValue:self.month],
                              [[KeyLabelValue alloc]initWithLabel:@"Day of Month" andValue:self.dayOfWeek],
                              [[KeyLabelValue alloc]initWithLabel:@"Week of Month" andValue:self.weekOfMonth],
                              nil];
    return result;
}


@end
