//
//  SettingsStoreUserDefaults.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseSettingsStore.h"

@interface SettingsStoreUserDefaults : BaseSettingsStore

+ (SettingsStoreUserDefaults *)sharedStore;

@end
