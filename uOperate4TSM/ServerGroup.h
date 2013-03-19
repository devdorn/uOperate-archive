//
//  ServerGroup.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItem.h"

@interface ServerGroup : BaseOperationItem

@property (nonatomic, copy) NSString *groupDescription;
@property (nonatomic, strong) NSMutableArray *groupMembers;
@property (nonatomic, copy) NSString *groupName;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *profile;

@end
