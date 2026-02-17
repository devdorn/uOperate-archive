//
//  SettingsManager.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 30.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface SettingsManager : NSObject

+ (SettingsManager *)sharedManager;

- (void)setBaseServerUrl:(NSString *)baseServerUrl;
- (NSString *)baseServerUrl;

- (void)timeZoneForRestkitMapping:(NSString *)timeZone;
- (NSString *)timeZoneForRestkitMapping;

- (void)setUseDemoData:(BOOL)useDemoData;
- (BOOL)useDemoData;

- (void)setMaxRecordsPerPage:(NSUInteger)maxRecords;
- (NSUInteger)maxRecordsPerPage;


@end
