//
//  OperationItemAction.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface OperationItemAction : NSObject

@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *titel;
@property (nonatomic, copy) NSString *rawCommand;
@property (nonatomic, getter = isMultiple) BOOL multiple;
@property (nonatomic, strong) NSMutableArray *actionParameter;

@end
