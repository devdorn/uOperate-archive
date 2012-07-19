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
#import "OperationItemActionParameterComplexValue.h"
#import "SoftwareVersionRange.h"
#import "OperationItemActionParameterComplexValue.h"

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
        
        BOOL result = [SoftwareVersionRange isVersion:version inSoftwareVersionRange:action.availableVersionRange];

        if ((action.needOperationItem && [action.operationItems count] == 0)) {
            result = false;
        } 
        
        return result;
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
              [param.possibleValues filterUsingPredicate:parameterValuePredicate];
          }
      }
        [action.parameterGroups filterUsingPredicate:parameterGroupPredicate];
    }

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
    NSMutableArray *actions = [[NSMutableArray alloc] init];
    
    NSArray *plistContent = [self plistContentForOperationItemType:type];
    
    for (NSDictionary *actionDict in plistContent) {
        OperationItemAction *action = [[OperationItemAction alloc] 
                                       initWithName:[actionDict objectForKey:@"Name"]  
                                       title:[actionDict objectForKey:@"Title"] 
                                       operationItems:_operationItems
                                       andIdentifier:[[actionDict objectForKey:@"Identifier"] intValue]];
        action.availableVersionRange = [SoftwareVersionRange versionRangeForArray:[actionDict objectForKey:@"VersionRange"]];

        if ([actionDict objectForKey:@"Hidden"]) {
            action.hidden = [[actionDict objectForKey:@"Hidden"] boolValue];                
        }
        
        action.parameterGroups = [self operationItemActionParameterGroupsFromPlistArray:[actionDict objectForKey:@"ParameterGroups"] andOperationItemAction:action];
        
        [actions addObject:action];
    }

    return actions;
}

- (NSMutableArray *)operationItemActionParameterGroupsFromPlistArray:(NSArray *)plistContent 
                                              andOperationItemAction:(OperationItemAction *)action {
    
    NSMutableArray *actionParamGroups = [[NSMutableArray alloc] init];
    
    for (NSDictionary *actionParamGroupDict in plistContent) {
        OperationItemActionParameterGroup *group = [[OperationItemActionParameterGroup alloc] 
                                                    initWithTitle:NSLocalizedString([actionParamGroupDict objectForKey:@"Title"], @"")
                                                    description:NSLocalizedString([actionParamGroupDict objectForKey:@"Description"], @"")
                                                    andOperationItemAction:action];
        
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
        OperationItemActionParameter *parameter = [self operationItemActionParameterFromDict:actionParamDict forOperationItemActionParameterGroup:paramGroup andVersionRange:versionRange]; 
        
        // set the the parameter key
        OperationItem *operationItem;
        
            // if single select, we remember the choices for this item
        if (paramGroup.operationItemAction.operationItems.count == 1) {
            operationItem = [paramGroup.operationItemAction.operationItems objectAtIndex:0];
        }
        
        // key with (operationItem) action and parameter specific data, to identify in userDefaults
        parameter.keyForUserDefaults = [parameter generateKeyForCurrentParameterWithAction:paramGroup.operationItemAction andOperationItem:operationItem];
        
        [actionParams addObject:parameter];
    }
    
    return actionParams;
}

- (OperationItemActionParameter *)operationItemActionParameterFromDict:(NSDictionary *)actionParamDict forOperationItemActionParameterGroup:(OperationItemActionParameterGroup *) paramGroup andVersionRange:(SoftwareVersionRange *)versionRange {
    
    OperationItemActionParameter *parameter = [[OperationItemActionParameter alloc] 
                                               initWithName:[actionParamDict objectForKey:@"Name"] 
                                               type:[actionParamDict objectForKey:@"Type"] 
                                               andOperationItemActionParameterGroup:paramGroup];
    
    parameter.rootParameter = YES; // default
    
    if ([parameter.type isEqualToString:kDynamicListParameter]) {
        parameter.dataSourceKey = [actionParamDict objectForKey:@"DataSourceKey"];     
    }
    
    if ([parameter.type isEqualToString:kCustomControlParameter]) {
        parameter.customValuesControllerName = [actionParamDict objectForKey:@"CustomValuesControllerName"];            
    }
    
    parameter.information = NSLocalizedString([actionParamDict objectForKey:@"Description"], @"");
    parameter.validationExpression = NSLocalizedString([actionParamDict objectForKey:@"ValidationExpression"], @"");
    
    parameter.defaultValueIndex = [[actionParamDict objectForKey:@"DefaultValueIndex"] intValue];  

    if ([actionParamDict objectForKey:@"Required"]) {
        parameter.required = [[actionParamDict objectForKey:@"Required"] boolValue]; 
    }
    if ([actionParamDict objectForKey:@"Hidden"]) {
        parameter.hidden = [[actionParamDict objectForKey:@"Hidden"] boolValue];    
    }
    
    if ([actionParamDict objectForKey:@"SaveParameterValuesForOperationItems"]) {
        parameter.saveParameterValuesForOperationItems = [[actionParamDict objectForKey:@"SaveParameterValuesForOperationItems"] boolValue];    
    }
    
    if ([actionParamDict objectForKey:@"VersionRange"]) {
        parameter.availableVersionRange = [SoftwareVersionRange versionRangeForArray:[actionParamDict objectForKey:@"VersionRange"]];
    } else {
        // use given versionRange (from Action)
        parameter.availableVersionRange = versionRange;
    }
    
    parameter.possibleValues = [self operationItemActionParameterValuesFromPlistArray:[actionParamDict objectForKey:@"PossibleValues"] andOperationItemActionParameter:parameter];
    
    //        for (OperationItemActionParameterValue *val in parameter.possibleValues) {
    //            [self printPossibleValues:val];
    //        }

    return parameter;
}

- (void)printPossibleValues:(OperationItemActionParameterValue *)value {
    
    if (![value.content isKindOfClass:[OperationItemActionParameterValue class]]) {
       XLog(@"----subvalues %@", value);
    } else {
        XLog(@"possible Value = %@", value.content);    
    }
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
        
        OperationItemActionParameterValue *paramValue;
        
        id value = [actionParamValueDict objectForKey:@"Value"];
        if ([value isKindOfClass:[NSDictionary class]]) {
            OperationItemActionParameter *tmpParam = [self operationItemActionParameterFromDict:value forOperationItemActionParameterGroup:param.operationItemActionParameterGroup andVersionRange:param.availableVersionRange];
            tmpParam.rootParameter = NO;
            paramValue = [[OperationItemActionParameterValue alloc] initWithType:type content:tmpParam andOperationItemActionParameter:param];
            [actionParamValues addObject:paramValue];
            continue;
        }

       // XLog(@"[actionParamValueDict objectForKey:Value] = %@", [actionParamValueDict objectForKey:@"Value"]);
        
        paramValue = [[OperationItemActionParameterValue alloc] initWithType:type content:[actionParamValueDict objectForKey:@"Value"] andOperationItemActionParameter:param];
        
        paramValue.required = param.required;

        if ([actionParamValueDict objectForKey:@"Hidden"]) {
            paramValue.hidden = [[actionParamValueDict objectForKey:@"Hidden"] boolValue];               
        }

        if ([actionParamValueDict objectForKey:@"VersionRange"]) {
            paramValue.availableVersionRange = [SoftwareVersionRange versionRangeForArray:[actionParamValueDict objectForKey:@"VersionRange"]];
        } else {
            // use versionRange from parameter
            paramValue.availableVersionRange = param.availableVersionRange;
        }
        
        paramValue.customCellName = [actionParamValueDict objectForKey:@"CustomCellName"];
        
        // is our calculated position equal the defaultindex, then we are the default value
        if (param.defaultValueIndex == [actionParamValues count]) {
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
            // DEBUG!!!!
            plistName = @"TestActions";
//            plistName = @"DriveActions";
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
