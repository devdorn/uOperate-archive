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

- (id)initWithOperationItemType:(OperationItemType)type andOperationItems:(NSArray *)operationItems {
    self = [super init];
    if (self) {
        _type = type;
        _operationItems = operationItems;
    }
    return self;
}

- (NSArray *)operationItemActionsForSoftwareVersion:(NSNumber *)version {
    NSMutableArray *actions = [self operationItemActionsForOperationItemType:_type];
    XLog(@"actions count %d", [actions count]);
    
    NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {

        OperationItemAction *action = evaluatedObject;
        return ([version floatValue] >= action.availableVersionRange.minVersion 
                && [version floatValue] <= action.availableVersionRange.maxVersion);
    }];

    NSArray *result =  [actions filteredArrayUsingPredicate:predicate];
        XLog(@"result count %d", [result count]);
    return result;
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

+ (NSArray *)disableOperationItemActionsParameters:(NSArray *)operationItemActions withValues:(NSArray *)values forKey:(NSString *)key {
    NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemAction *action = evaluatedObject;
        
        for (OperationItemActionParameterGroup *paramGroup in action.parameterGroups) {
            for (OperationItemActionParameter *param in paramGroup.parameters) {
                if ([values containsObject:[param valueForKey:key]]) {
                    param.disabled = YES;
                    return YES;
                } 
            }
        }
        return NO;
    }];
    
    return [operationItemActions filteredArrayUsingPredicate:predicate];
}

+ (NSArray *)disableOperationItemActions:(NSArray *)operationItemActions withValues:(NSArray *)values forKey:(NSString *)key {
    NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(id evaluatedObject, NSDictionary *bindings) {
        OperationItemAction *action = evaluatedObject;
        
        if ([values containsObject:[action valueForKey:key]]) {
            action.disabled = YES;
            return YES;
        }
        return NO;
    }];
    
    return [operationItemActions filteredArrayUsingPredicate:predicate];
}


- (SoftwareVersionRange)versionRangeForArray:(NSArray *)rangeArray {
    SoftwareVersionRange versionRange = MAX_SOFTWARE_VERSION_RANGE;
    if (!rangeArray || rangeArray.count != 2) {
        if (rangeArray.count == 1) {
            // only min is given
            versionRange.minVersion = [[rangeArray objectAtIndex:0] floatValue];
        }
    } else {
        versionRange = makeSoftwareVersionRange([[rangeArray objectAtIndex:0] floatValue], 
                                                [[rangeArray objectAtIndex:1] floatValue]);
    }
    return versionRange;
}

- (NSMutableArray *)operationItemActionsForOperationItemType:(OperationItemType)type {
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
            action.availableVersionRange = [self versionRangeForArray:[actionDict objectForKey:@"VersionRange"]];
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
                                                   versionRange:(SoftwareVersionRange)versionRange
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

        if ([actionParamDict objectForKey:@"VersionRange"]) {
            parameter.availableVersionRange = [self versionRangeForArray:[actionParamDict objectForKey:@"VersionRange"]];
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
        
        OperationItemActionParameterValue *paramValue = [[OperationItemActionParameterValue alloc] initWithType:type value:[actionParamValueDict objectForKey:@"Value"] andOperationItemActionParameter:param];
        
        paramValue.required = param.required;
        
        if ([actionParamValueDict objectForKey:@"VersionRange"]) {
            paramValue.availableVersionRange = [self versionRangeForArray:[actionParamValueDict objectForKey:@"VersionRange"]];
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
