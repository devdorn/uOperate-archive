//
//  OperationItemActionParameterComplexValue.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@class OperationItemActionParameterValue;

@interface OperationItemActionParameterComplexValue : NSObject <NSCopying, NSCoding>

@property (nonatomic, strong) NSMutableArray *operationItemActionParameterValues;
@property (nonatomic, strong) NSMutableArray *operationItemActionParameters;

- (void)setOperationItemActionParameterValue:(OperationItemActionParameterValue *)selectedItem; 
- (OperationItemActionParameterValue *)operationItemActionParameterValue;

@end
