//
//  OperationItemActionsReader.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 28.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"

@implementation OperationItemActionsReader

- (id)initWithOperationItemType:(OperationItemType)type {
    self = [super init];
    if (self) {
        _type = type;
    }
    return self;
}

- (NSMutableArray *)operationItemActionsForOperationItemType:(OperationItemType)type {
    NSMutableArray *actions = [[NSMutableArray alloc] init];
    
    NSArray *plistContent = [self plistContentForOperationItemType:type];
    
    for (NSDictionary *action in plistContent) {
        
    }
    
    return actions;
}


- (NSArray *)plistContentForOperationItemType:(OperationItemType)type {
    
    NSString *plistName;
    
    switch (type) {
        case OperationItemTypeDrive:{
            plistName = @"DriveActions";
            break;
        }
        case OperationItemTypeLibrary: {
            plistName = @"LibraryActions";
            break;
        }
        default:
            break;
    }
    
    NSString *plistPath = [[NSBundle mainBundle] pathForResource:plistName ofType:@"plist"];
    NSArray *content = [NSArray arrayWithContentsOfFile:plistPath];
    
    return content;
}

@end
