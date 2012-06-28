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
}

- (id)initWithOperationItemType:(OperationItemType)type;

@end
