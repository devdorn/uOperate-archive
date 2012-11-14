//
//  ObjectMappings.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ObjectMappings.h"
#import "ResultStatus.h"
#import "Server.h"

@implementation ObjectMappings
+ (RKObjectMapping *)RKObjectMapping{ return nil; }
@end


#pragma mark - ServerMappings

@implementation ServerMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[Server class]];
    [mapping mapAttributes:@"serverName", @"hostName", @"roles", @"status", @"version", nil];
    
//    [mapping mapKeyPath:@"serverName" toAttribute:@"serverName"];
//    [mapping mapKeyPath:@"hostName" toAttribute:@"hostName"];
//    [mapping mapKeyPath:@"roles" toAttribute:@"roles"];
//    [mapping mapKeyPath:@"status" toAttribute:@"status"];
//    [mapping mapKeyPath:@"version" toAttribute:@"version"];

    return mapping;
}

@end

#pragma mark - ResultStatusMappings

@implementation ResultStatusMappings

+ (RKObjectMapping *)RKObjectMapping {
    RKObjectMapping *mapping = [RKObjectMapping mappingForClass:[ResultStatus class]];
    [mapping mapAttributes:@"code", @"message", nil];
    
//    [mapping mapKeyPath:@"code" toAttribute:@"code"];
//    [mapping mapKeyPath:@"message" toAttribute:@"message"];
    return mapping;
}

@end

