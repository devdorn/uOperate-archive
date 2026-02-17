//
//  ResultStatus.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.11.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface RequestResultStatus : NSObject

@property (nonatomic) NSInteger code;
@property (nonatomic, copy) NSString *message;
@property (nonatomic) NSInteger maxRecordCount;
@property (nonatomic) NSInteger maxFilteredRecordCount;

@end
