//
//  KIFTestStep+Library.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "KIFTestStep.h"

@interface KIFTestStep (Library)

+ (NSArray *)librayStepsToEnsureCheckinVolumename;
+ (NSArray *)librayStepsToEnsureCheckinOwner;
+ (NSArray *)librayStepsToEnsureCheckinCheckLabelForLibraryType:(NSString *)libraryType;
+ (NSArray *)librayStepsToEnsureCheckinParameterAndValuesForLibraryType:(NSString *)libraryType;

+ (NSArray *)librayStepsToEnsureCheckoutParameterAndValuesForLibraryType:(NSString *)libraryType;
+ (NSArray *)librayStepsToEnsureLabelParameterAndValuesForLibraryType:(NSString *)libraryType;

+ (NSArray *)librayStepsToEnsureLabelVolumeNameForLibraryType:(NSString *)libraryType;

@end
