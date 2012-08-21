//
//  ObjectMappings.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ObjectMappings.h"
#import "Server.h"

@implementation ObjectMappings
+ (RKObjectMapping *)RKObjectMapping{ return nil; }
@end

@implementation ServerMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping* mapping = [RKObjectMapping mappingForClass:[Server class]];
    [mapping mapKeyPath:@"serverName" toAttribute:@"serverName"];
    [mapping mapKeyPath:@"hostName" toAttribute:@"hostName"];
    [mapping mapKeyPath:@"roles" toAttribute:@"roles"];
    [mapping mapKeyPath:@"status" toAttribute:@"status"];
    [mapping mapKeyPath:@"version" toAttribute:@"version"];

    return mapping;
}

@end
