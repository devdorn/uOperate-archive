//
//  OperationItemActionsReader.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 28.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItem.h"

@interface OperationItemActionsReader : NSObject {
    
    OperationItemType _type;
    NSArray *_operationItems;
}

- (id)initWithOperationItemType:(OperationItemType)type andOperationItems:(NSArray *)operationItems;
- (NSArray *)operationItemActionsForSoftwareVersion:(NSInteger)version;

@end
