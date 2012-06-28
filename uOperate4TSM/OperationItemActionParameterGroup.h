//
//  OperationItemActionParameterGroup.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 27.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@class OperationItemAction;

@interface OperationItemActionParameterGroup : NSObject

@property (nonatomic, weak) OperationItemAction *operationItemAction;

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *description;
@property (nonatomic, strong) NSMutableArray *parameters;

- (id)initWithTitle:(NSString *)title description:(NSString *)description andParameters:(NSMutableArray *)parameters;
- (id)initWithTitle:(NSString *)title description:(NSString *)description Parameters:(NSMutableArray *)parameters andOperationItemAction:(OperationItemAction *)operationItemAction;

@end
