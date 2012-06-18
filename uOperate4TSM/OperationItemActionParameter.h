//
//  OperationItemActionParameter.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItemActionParameterValue.h"

@interface OperationItemActionParameter : NSObject

@property (nonatomic, copy) NSString *name;
@property (nonatomic, strong) OperationItemActionParameterValue *value;
// should be alway first position (0) if negativ, no default value
@property (nonatomic) NSInteger defaultValueIndex;
@property (nonatomic, strong) NSMutableArray *possibleValues;
@end
