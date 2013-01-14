//
//  KIFTestStep+Path.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep.h"

@interface KIFTestStep (Path)

+ (NSArray *)pathStepsToEnsureParameterForDestType:(NSString *)destType;

@end
