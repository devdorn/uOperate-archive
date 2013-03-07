//
//  KIFTestStep+StoragePoolVolume.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 04.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep.h"

@interface KIFTestStep (StoragePoolVolume)

+ (NSArray *)storagePoolVolumeStepsToEnsureDefineParameterAndValuesForAccessStrategie:(DeviceClassAccessStrategie)accessStrategie pooltype:(NSString *)pooltype andDeviceClassName:(NSString *)deviceClassName;

+ (NSArray *)storagePoolVolumeStepsToEnsureUpdateParameterAndValuesForAccessStrategie:(DeviceClassAccessStrategie)accessStrategie andPooltype:(NSString *)pooltype;

+ (NSArray *)storagePoolVolumeStepsToEnsureRestoreParameterAndValues;

@end
