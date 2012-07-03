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
#import "SoftwareVersionRange.h"

@implementation OperationItemActionsReader

- (id)initWithOperationItemType:(OperationItemType)type andOperationItems:(NSArray *)operationItems {
    self = [super init];
    if (self) {
        _type = type;
        _operationItems = operationItems;
    }
    return self;
}

- (NSArray *)operationItemActionsForSoftwareVersion:(NSString *)version {
    NSArray *actions = [self operationItemActionsForOperationItemType:_type];
    // we want to remove stuff, so make a copy!
    NSMutableArray *copyActions = [[NSMutableArray alloc] initWithArray:actions copyItems:YES];
    
    // Filter actions
    NSPredicate *actionPredicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemAction *action = evaluatedObject;
        return ([SoftwareVersionRange isVersion:version inSoftwareVersionRange:action.availableVersionRange]);
    }];

    // filter parameterGroup
    NSPredicate *parameterGroupPredicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemActionParameterGroup *actionParameterGroup = evaluatedObject;
        return ([actionParameterGroup.parameters count] > 0);
    }];
    
    // filter parameters
    NSPredicate *parameterPredicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemActionParameter *actionParameter = evaluatedObject;
        return ([SoftwareVersionRange isVersion:version inSoftwareVersionRange:actionParameter.availableVersionRange]);
    }];

    // filter parameter values
    NSPredicate *parameterValuePredicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemActionParameterValue *actionParameterValue = evaluatedObject;
        return ([SoftwareVersionRange isVersion:version inSoftwareVersionRange:actionParameterValue.availableVersionRange]);
    }];

    [copyActions filterUsingPredicate:actionPredicate];
    
    for (OperationItemAction *action in copyActions) {
      for (OperationItemActionParameterGroup *paramGroup in action.parameterGroups) {
          [paramGroup.parameters filterUsingPredicate:parameterPredicate];
          for (OperationItemActionParameter *param in paramGroup.parameters) {
              [param.parameterValues filterUsingPredicate:parameterValuePredicate];
          }
      }
        [action.parameterGroups filterUsingPredicate:parameterGroupPredicate];
    }

//    for (OperationItemAction *action in copyActions) {
//        if (![self version:version inSoftwareVersionRange:action.availableVersionRange]) {
//            [copyActions removeObject:action];
//        }
//        for (OperationItemActionParameterGroup *paramGroup in action.parameterGroups) {
//            for (OperationItemActionParameter *param in paramGroup.parameters) {
//                if (![self version:version inSoftwareVersionRange:param.availableVersionRange]) {
//                    [paramGroup.parameters removeObject:param];
//                } else {
//                    for (OperationItemActionParameterValue *value in param.possibleValues) {
//                        if (![self version:version inSoftwareVersionRange:value.availableVersionRange]) {
//                            [param.possibleValues removeObject:value];
//                        }
//                    }
//                }
//            }
//        }
//    }
    return copyActions;
}


+ (NSArray *)operationItemActionsForOperationItemActionParameters:(NSArray*)operationItemActions withParameterType:(NSString *)type {
    NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemAction *action = evaluatedObject;
        
        for (OperationItemActionParameterGroup *paramGroup in action.parameterGroups) {
            for (OperationItemActionParameter *param in paramGroup.parameters) {
                if ([param.type isEqualToString:type]) {
                    return YES;
                }
            }
        }
        return NO;
    }];
    
    return [operationItemActions filteredArrayUsingPredicate:predicate];
}

+ (NSArray *)operationItemActionsForOperationItemActionParameters:(NSArray *)operationItemActions withValues:(NSArray *)values forKey:(NSString *)key {
    NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemAction *action = evaluatedObject;
        
        for (OperationItemActionParameterGroup *paramGroup in action.parameterGroups) {
            for (OperationItemActionParameter *param in paramGroup.parameters) {
                return [values containsObject:[param valueForKey:key]];
            }
        }
        return NO;
    }];
    
    return [operationItemActions filteredArrayUsingPredicate:predicate];
}

+ (OperationItemActionParameter *)filterOperationItemActionsParameterForOperationItemAction:(OperationItemAction *)operationItemAction withValues:(NSArray *)values forKey:(NSString *)key {

    for (OperationItemActionParameterGroup *paramGroup in operationItemAction.parameterGroups) {
        for (OperationItemActionParameter *param in paramGroup.parameters) {
            if ([values containsObject:[param valueForKey:key]]) {
                return param;
            }
        }
    }
    
    return nil;
}

+ (NSArray *)hideOperationItemActionsParameters:(NSArray *)operationItemActions withValues:(NSArray *)values forKey:(NSString *)key {
    NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemAction *action = evaluatedObject;
        
        OperationItemActionParameter *param = [self filterOperationItemActionsParameterForOperationItemAction:action withValues:values forKey:key];
        if (param) {
            param.hidden = YES;
            return YES;
        }
        
        return NO;
    }];
    
    return [operationItemActions filteredArrayUsingPredicate:predicate];
}

+ (NSArray *)disableOperationItemActionsParameters:(NSArray *)operationItemActions withValues:(NSArray *)values forKey:(NSString *)key {
    NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemAction *action = evaluatedObject;
        
        OperationItemActionParameter *param = [self filterOperationItemActionsParameterForOperationItemAction:action withValues:values forKey:key];
        if (param) {
            param.disabled = YES;
            return YES;
        }
        
        return NO;
    }];
    
    return [operationItemActions filteredArrayUsingPredicate:predicate];
}

+ (NSArray *)hideOperationItemActions:(NSArray *)operationItemActions withValues:(NSArray *)values forKey:(NSString *)key {
    NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemAction *action = evaluatedObject;
        
        if ([values containsObject:[action valueForKey:key]]) {
            action.hidden = YES;
            return YES;
        }
        return NO;
    }];
    
    return [operationItemActions filteredArrayUsingPredicate:predicate];
}

- (NSArray *)operationItemActionsForOperationItemType:(OperationItemType)type {
    static NSMutableDictionary *cachedActions = nil;

    if (!cachedActions) {
        cachedActions = [[NSMutableDictionary alloc] init];
    }
 
    NSString *key = [NSString stringWithFormat:@"ItemType_%d", type];
    
    if (![cachedActions objectForKey:key]) {
           
    
        NSMutableArray *actions = [[NSMutableArray alloc] init];
        NSArray *plistContent = [self plistContentForOperationItemType:type];
        
        for (NSDictionary *actionDict in plistContent) {
            OperationItemAction *action = [[OperationItemAction alloc] 
                                           initWithName:[actionDict objectForKey:@"Name"]  
                                           title:[actionDict objectForKey:@"Title"] 
                                           operationItems:_operationItems
                                           andIdentifier:[[actionDict objectForKey:@"Identifier"] intValue]];
            action.availableVersionRange = [SoftwareVersionRange versionRangeForArray:[actionDict objectForKey:@"VersionRange"]];
            action.parameterGroups = [self operationItemActionParameterGroupsFromPlistArray:[actionDict objectForKey:@"ParameterGroups"] andOperationItemAction:action];
            
            [actions addObject:action];
        }
    
        [cachedActions setObject:actions forKey:key];
    }
    
    return [cachedActions objectForKey:key];
}

- (NSMutableArray *)operationItemActionParameterGroupsFromPlistArray:(NSArray *)plistContent 
                                              andOperationItemAction:(OperationItemAction *)action {
    
    NSMutableArray *actionParamGroups = [[NSMutableArray alloc] init];
    
    for (NSDictionary *actionParamGroupDict in plistContent) {
        OperationItemActionParameterGroup *group = [[OperationItemActionParameterGroup alloc] 
                                                    initWithTitle:[actionParamGroupDict objectForKey:@"Title"] 
                                                    description:[actionParamGroupDict objectForKey:@"Description"] andOperationItemAction:action];
        
        group.parameters = [self operationItemActionParametersFromPlistArray:
                            [actionParamGroupDict objectForKey:@"Parameters"]
                                                                versionRange:action.availableVersionRange
                                        andOperationItemActionParameterGroup:group];
        
        [actionParamGroups addObject:group];
    }
    
    return actionParamGroups;
}


- (NSMutableArray *)operationItemActionParametersFromPlistArray:(NSArray *)plistContent
                                                   versionRange:(SoftwareVersionRange *)versionRange
                                              andOperationItemActionParameterGroup:(OperationItemActionParameterGroup *)paramGroup {
    NSMutableArray *actionParams = [[NSMutableArray alloc] init];
    
    for (NSDictionary *actionParamDict in plistContent) {
        OperationItemActionParameter *parameter = [[OperationItemActionParameter alloc] 
                                                   initWithName:[actionParamDict objectForKey:@"Name"] 
                                                   type:[actionParamDict objectForKey:@"Type"] 
                                                   andOperationItemActionParameterGroup:paramGroup];
        
        parameter.description = [actionParamDict objectForKey:@"Description"];    

        // if ([actionParamDict objectForKey:@"DefaultValueIndex"]) {
        parameter.defaultValueIndex = [[actionParamDict objectForKey:@"DefaultValueIndex"] intValue];    
        // }

       // if ([actionParamDict objectForKey:@"Required"]) {
        parameter.required = [[actionParamDict objectForKey:@"Required"] boolValue];    
       // }
        
        parameter.saveParameterValuesForOperationItemInstance = [[actionParamDict objectForKey:@"SaveParameterValuesForOperationItemInstance"] boolValue];    

        if ([actionParamDict objectForKey:@"VersionRange"]) {
            parameter.availableVersionRange = [SoftwareVersionRange versionRangeForArray:[actionParamDict objectForKey:@"VersionRange"]];
        } else {
            // use given versionRange (from Action)
            parameter.availableVersionRange = versionRange;
        }
    
        parameter.possibleValues = [self operationItemActionParameterValuesFromPlistArray:[actionParamDict objectForKey:@"PossibleValues"] andOperationItemActionParameter:parameter];
        
        [actionParams addObject:parameter];
    }
    
    return actionParams;
}


- (NSMutableArray *)operationItemActionParameterValuesFromPlistArray:(NSArray *)plistContent
                           andOperationItemActionParameter:(OperationItemActionParameter *)param {
    NSMutableArray *actionParamValues = [[NSMutableArray alloc] init];

    for (NSDictionary *actionParamValueDict in plistContent) {
        NSString *type = [actionParamValueDict objectForKey:@"Type"];
        if (!type) {
            // no type defined, use type of parameter
            type = param.type;
        }
        
        OperationItemActionParameterValue *paramValue = [[OperationItemActionParameterValue alloc] initWithType:type content:[actionParamValueDict objectForKey:@"Value"] andOperationItemActionParameter:param];
        
        paramValue.required = param.required;
        
        if ([actionParamValueDict objectForKey:@"VersionRange"]) {
            paramValue.availableVersionRange = [SoftwareVersionRange versionRangeForArray:[actionParamValueDict objectForKey:@"VersionRange"]];
        } else {
            // use versionRange from parameter
            paramValue.availableVersionRange = param.availableVersionRange;
        }
        
        // is our calculated position equal the defaultindex, then we are the default value
        if (param.defaultValueIndex == [actionParamValues count] + 1) {
            paramValue.defaultValue = YES;
        }

        [actionParamValues addObject:paramValue];
    }
    
    return actionParamValues;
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
