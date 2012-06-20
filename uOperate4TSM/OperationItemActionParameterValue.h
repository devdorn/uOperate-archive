//
//  OperationItemActionParameterValue.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef enum {
    OperationItemActionParameterValueTypeList = 0
} OperationItemActionParameterValueType;

@interface OperationItemActionParameterValue : NSObject

- (id)initForVersionRange:(SoftwareVersionRange)versionRange 
                 withType:(OperationItemActionParameterValueType)type 
                 andValue:(id)value;

@property (nonatomic) OperationItemActionParameterValueType type;
@property (nonatomic, strong) id value;
@property (nonatomic) SoftwareVersionRange availableVersionRange;

@end
