//
//  KIFTestStep+Additions.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "KIFTestStep.h"

@interface KIFTestStep (Additions)

+ (NSArray *)stepsToReset;
+ (NSArray *)stepsToEnsureServerList;

@end
