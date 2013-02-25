//
//  ServerActivityLogMesage.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 25.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface ServerActivityLogMessage : NSObject

@property (nonatomic, copy) NSString *messageId;
@property (nonatomic, copy) NSString *startDate;
@property (nonatomic, copy) NSString *message;
//I, W, E, S or D
@property (nonatomic, copy) NSString *severity;

@end
