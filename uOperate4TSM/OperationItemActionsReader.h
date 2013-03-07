//
//  OperationItemActionsReader.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 28.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@class OperationItemAction;
@class OperationItemActionParameter;

@interface OperationItemActionsReader : NSObject {
    OperationItemType _type;
    NSArray *_operationItems;
}

+ (NSArray *)operationItemActionsForOperationItemActionParameters:(NSArray *)operationItemActions withParameterType:(NSString *)type;
+ (NSArray *)operationItemActionsForOperationItemActionParameters:(NSArray *)operationItemActions withValues:(NSArray *)values forKey:(NSString *)key ;

+ (NSArray *)disableOperationItemActions:(NSArray *)operationItemActions forParametersWithValues:(NSArray *)values forKey:(NSString *)key;
+ (NSArray *)hideOperationItemActions:(NSArray *)operationItemActions forParametersWithValues:(NSArray *)values forKey:(NSString *)key;

+ (NSArray *)hideOperationItemActions:(NSArray *)operationItemActions withValues:(NSArray *)values forKey:(NSString *)key;
+ (void)hideOperationItemActions:(NSArray *)operationItemActions exceptName:(NSString *)name;
+ (void)hideOperationItemActionParametersFromOperationItemAction:(OperationItemAction *)action except:(NSArray *)visibleParameter;
+ (void)hideOperationItemActionParameterValues:(NSArray *)values
               fromOperationItemActionParameter:(OperationItemActionParameter *)parameter;
+ (OperationItemAction *)operationItemActionForName:(NSString *)operationItemActionName inArray:(NSArray *)sourceArray;
+ (OperationItemAction *)operationItemActionForIdentifier:(NSInteger)operationItemActionIdentifier inArray:(NSArray *)sourceArray;
+ (NSArray *)plistContentForOperationItemType:(OperationItemType)type;
+ (NSDictionary *)operationItemActionIdentifierForOperationItemType:(OperationItemType)type;

- (id)initWithOperationItemType:(OperationItemType)type andOperationItems:(NSArray *)operationItems;
- (NSArray *)operationItemActionsForSoftwareVersion:(NSString *)version;

@end
