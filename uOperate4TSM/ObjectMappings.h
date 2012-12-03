//
//  ObjectMappings.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <RestKit/RestKit.h>

@interface ObjectMappings : NSObject
+ (RKObjectMapping *)RKObjectMapping;
@end

@interface ResultStatusMappings : ObjectMappings
@end

@interface TsmServerMappings : ObjectMappings
@end

@interface TsmServersMappings : ObjectMappings
@end

@interface ActionCommandMappings : ObjectMappings
@end

@interface CapabilityMappings : ObjectMappings
@end

@interface CapabilityPostRequestMappings : ObjectMappings
@end

@interface CapabilityPostRequestWrapperMappings : ObjectMappings
@end


@interface OperationItemActionLogEntryMappings : ObjectMappings
@end

@interface LibraryMappings : ObjectMappings
@end

@interface LibraryVolumeMappings : ObjectMappings
@end

@interface DriveMappings : ObjectMappings
@end

