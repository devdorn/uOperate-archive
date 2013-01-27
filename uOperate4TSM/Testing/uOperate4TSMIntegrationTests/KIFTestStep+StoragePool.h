//
//  KIFTestStep+StoragePool.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep.h"

@interface KIFTestStep (StoragePool)

+ (NSArray *)storagePoolStepsToEnsureBackupParameterAndValuesForAccessStrategie:(DeviceClassAccessStrategie)accessStrategie;
+ (NSArray *)storagePoolStepsToEnsureCopyParameterAndValuesForAccessStrategie:(DeviceClassAccessStrategie)accessStrategie;
+ (NSArray *)storagePoolStepsToEnsureRestoreParameterAndValues;
+ (NSArray *)storagePoolStepsToEnsureUpdateParameterAndValuesForPooltype:(NSString *)pooltype
                                                         accessStrategie:(DeviceClassAccessStrategie)accessStrategie
                                                         deviceClassName:(NSString *)deviceClassName
                                                           andPoolFormat:(NSString *)poolFormat;

@end
