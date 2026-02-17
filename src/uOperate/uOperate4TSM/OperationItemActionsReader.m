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

        if (action.maxOperationItems == -1) {
            // -1 means any selection (including no selection) == independent of selected operationItems!
            result &= YES;
        } else if (action.maxOperationItems != NSNotFound
            && [action.operationItems count] != action.maxOperationItems) {
            // there is a max defined and the current selected itemcont is different
            result = NO;
        } else if (action.maxOperationItems == NSNotFound && [action.operationItems count] == 0) {
            // NSNotFound means no max but at least one
            result = NO;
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
                if ([Common string:param.type isEqualToString:type]) {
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

+ (NSArray *)hideOperationItemActions:(NSArray *)operationItemActions forParametersWithValues:(NSArray *)values forKey:(NSString *)key {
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


+ (void)hideOperationItemActionParametersFromOperationItemAction:(OperationItemAction *)action except:(NSArray *)visibleParameter {
    for (OperationItemActionParameterGroup *group in action.parameterGroups) {
        for (OperationItemActionParameter *param in group.parameters) {
            if (![self isParameterName:param.name inArray:visibleParameter]) {
                param.hidden = YES;
            }
        }
    }
}

+ (void)hideOperationItemActionParameterValues:(NSArray *)values
                    fromOperationItemActionParameter:(OperationItemActionParameter *)parameter {
    for (NSString *parameterValue in values) {
        [parameter operationItemActionValueWithContent:parameterValue isVisible:NO];    
    }
}


+ (BOOL)isParameterName:(NSString *)name inArray:(NSArray *)array {
    NSUInteger foundIdx = [array indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
        if ([Common string:obj isEqualToString:name]) {
            *stop = YES;
            return YES;
        }
        return NO;
    }];
    
    return (foundIdx < array.count);
}


+ (NSArray *)disableOperationItemActions:(NSArray *)operationItemActions forParametersWithValues:(NSArray *)values forKey:(NSString *)key {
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

+ (void)hideOperationItemActions:(NSArray *)operationItemActions exceptName:(NSString *)name {
    for (OperationItemAction *action in operationItemActions) {
        if (![action.name isEqualToString:name]) {
            action.hidden = YES;
        }
    }
}

- (NSArray *)operationItemActionsForOperationItemType:(OperationItemType)type {
    NSMutableArray *actions = [[NSMutableArray alloc] init];
    
    NSArray *plistContent = [OperationItemActionsReader plistContentForOperationItemType:type];
    
    for (NSDictionary *actionDict in plistContent) {
        NSString *actionTitle = [Common localizedString:
                                 [actionDict objectForKey:@"Title"]
                                 withLocalisationPrefix:@"OperationItemAction.title"];
        
        OperationItemAction *action = [[OperationItemAction alloc]
                                       initWithName:[actionDict objectForKey:@"Name"]  
                                       title:actionTitle
                                       operationItems:_operationItems
                                       andIdentifier:[[actionDict objectForKey:@"Identifier"] intValue]];
        action.availableVersionRange = [SoftwareVersionRange versionRangeForArray:[actionDict objectForKey:@"VersionRange"]];

        if ([actionDict objectForKey:@"Hidden"]) {
            action.hidden = [[actionDict objectForKey:@"Hidden"] boolValue];                
        }

        if ([actionDict objectForKey:@"UpdateAction"]) {
            action.updateAction = [[actionDict objectForKey:@"UpdateAction"] boolValue];
        }
        
        if ([actionDict objectForKey:@"CreateAction"]) {
            action.createAction = [[actionDict objectForKey:@"CreateAction"] boolValue];
        }
        
        if ([actionDict objectForKey:@"DeleteAction"]) {
            action.deleteAction = [[actionDict objectForKey:@"DeleteAction"] boolValue];
        }

        if ([actionDict objectForKey:@"RefreshList"]) {
            action.refreshList = [[actionDict objectForKey:@"RefreshList"] boolValue];
        }
        
        if ([actionDict objectForKey:@"RefreshSelected"]) {
            action.refreshSelected = [[actionDict objectForKey:@"RefreshSelected"] boolValue];
        }
        
        if ([actionDict objectForKey:@"MaxOperationItems"]) {
            action.maxOperationItems = [[actionDict objectForKey:@"MaxOperationItems"] intValue];
        } else {
            action.maxOperationItems = NSNotFound;
        }
        
        action.customPopUpController = [actionDict objectForKey:@"CustomPopUpController"];
        
        action.parameterGroups = [self operationItemActionParameterGroupsFromPlistArray:[actionDict objectForKey:@"ParameterGroups"] andOperationItemAction:action];
        
        [actions addObject:action];
    }

    return actions;
}

- (NSMutableArray *)operationItemActionParameterGroupsFromPlistArray:(NSArray *)plistContent 
                                              andOperationItemAction:(OperationItemAction *)action {
    
    NSMutableArray *actionParamGroups = [[NSMutableArray alloc] init];
    
    NSUInteger counter = 0;
    for (NSDictionary *actionParamGroupDict in plistContent) {
        counter++;
        NSString *groupTitel = [actionParamGroupDict objectForKey:@"Title"];
        NSString *actionGroupTitle = [Common localizedString:
                                 groupTitel
                                 withLocalisationPrefix:@"OperationItemActionParameterGroup.title"];

        NSString *groupPrefix = [NSString stringWithFormat:@"OperationItemActionParameterGroup.%@.%@.information", action.name, (groupTitel)?: [NSString stringWithFormat:@"%d", counter]];

        NSString *actionGroupInformation = [Common localizedStringWithLocalisationPrefix:groupPrefix];

        OperationItemActionParameterGroup *group = [[OperationItemActionParameterGroup alloc]
                                                    initWithTitle:actionGroupTitle
                                                    information:actionGroupInformation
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
    
    if ([Common string:parameter.type isEqualToString:kDynamicListParameter]) {
        parameter.dataSourceKey = [actionParamDict objectForKey:@"DataSourceKey"];     
    }
    
    parameter.customValuesControllerName = [actionParamDict objectForKey:@"CustomValuesControllerName"];

    NSString *parameterInformationPrefix = [NSString stringWithFormat:@"OperationItemActionParameter.%@.%@.information", paramGroup.operationItemAction.name, parameter.name];
    NSString *localizedParameterInformation = [Common localizedStringWithLocalisationPrefix:parameterInformationPrefix];

    if ([actionParamDict objectForKey:@"Information"]) {
        parameter.information = [actionParamDict objectForKey:@"Information"];
    } else {
        parameter.information = localizedParameterInformation;
    }

    NSMutableArray *validationExpressions = [[NSMutableArray alloc] init];
    if ([actionParamDict objectForKey:@"ValidationExpression"]) {
        [validationExpressions addObject:[actionParamDict objectForKey:@"ValidationExpression"]];
    } else if ([actionParamDict objectForKey:@"ValidationExpressions"]) {
        validationExpressions = [actionParamDict objectForKey:@"ValidationExpressions"];
    }
    
    parameter.validationExpressions = validationExpressions;
    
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

    // if action is "update action", we have to handle parameter values different
    parameter.updateActionParameterValue = paramGroup.operationItemAction.isUpdateAction;
    if (parameter.updateActionParameterValue) {
        parameter.saveParameterValuesForOperationItems = NO;
        parameter.updatePropertyName = [actionParamDict objectForKey:@"UpdatePropertyName"];
    }
    
    if ([actionParamDict objectForKey:@"MaximumSelectionCount"]) {
        parameter.maxDynamicListValueSelection = [[actionParamDict objectForKey:@"MaximumSelectionCount"] intValue];
    } else {
        parameter.maxDynamicListValueSelection = -1;
    }
    
    if ([actionParamDict objectForKey:@"NamelesParameter"]) {
        parameter.namelesParameter = [[actionParamDict objectForKey:@"NamelesParameter"] boolValue];
    }

    if ([actionParamDict objectForKey:@"WithSpacesQuoted"]) {
        parameter.withSpacesQuoted = [[actionParamDict objectForKey:@"WithSpacesQuoted"] boolValue];
    }
    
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


+ (OperationItemAction *)operationItemActionForName:(NSString *)operationItemActionName inArray:(NSArray *)sourceArray{
    OperationItemAction *result;

    NSArray *foundArray = [Common filterArray:sourceArray withKey:@"name" hasValue:operationItemActionName];

    if (foundArray.count == 1) {
        result = [foundArray objectAtIndex:0];
    }
    
    return result;
}

+ (OperationItemAction *)operationItemActionForIdentifier:(NSInteger)operationItemActionIdentifier inArray:(NSArray *)sourceArray{
    OperationItemAction *result;
    
    NSArray *foundArray = [Common filterArray:sourceArray withKey:@"identifier" hasValue:[NSNumber numberWithInteger:operationItemActionIdentifier]];
    
    if (foundArray.count == 1) {
        result = [foundArray objectAtIndex:0];
    }
    
    return result;
}

+ (NSArray *)plistContentForOperationItemType:(OperationItemType)type {
    
    NSString *plistName;
    switch (type) {
        case OperationItemTypeLibrary: {
            plistName = @"LibraryActions";
            break;
        }
        case OperationItemTypeDrive:{
            plistName = @"DriveActions";
            break;
        }
        case OperationItemTypeDatamover: {
            plistName = @"DatamoverActions";
            break;
        }
        case OperationItemTypePath: {
            plistName = @"PathActions";
            break;
        }
        case OperationItemTypeStoragePool: {
            plistName = @"StoragePoolActions";
            break;
        }
        case OperationItemTypeStoragePoolVolume: {
            plistName = @"StoragePoolVolumeActions";
            break;
        }
        case OperationItemTypeStoragePoolSpaceTrigger: {
            plistName = @"StoragePoolSpaceTriggerActions";
            break;
        }
        case OperationItemTypeTsmDatabase: {
            plistName = @"TsmDatabaseActions";
            break;
        }
        case OperationItemTypeTsmDatabaseLog: {
            plistName = @"TsmDatabaseLogActions";
            break;
        }
        case OperationItemTypeTsmDatabaseVolume: {
            plistName = @"TsmDatabaseVolumeActions";
            break;
        }
        case OperationItemTypeTsmDatabaseLogVolume: {
            plistName = @"TsmDatabaseLogVolumeActions";
            break;
        }
        case OperationItemTypeAdminSchedule:
            plistName = @"AdminScheduleActions";
            break;
            
        case OperationItemTypeServerScript:
            plistName = @"ServerScriptActions";
            break;

        case OperationItemTypeServerOption:
            plistName = @"ServerOptionActions";
            break;

        case OperationItemTypeServerGroup:
            plistName = @"ServerGroupActions";
            break;
        
        case OperationItemTypeDomain:
            plistName = @"DomainActions";
            break;
            
        case OperationItemTypePolicySet:
            plistName = @"PolicySetActions";
            break;
            
        case OperationItemTypeManagementClass:
            plistName = @"ManagementClassActions";
            break;
        case OperationItemTypeClientSchedule:
            plistName = @"ClientScheduleActions";
            break;
        default:
            plistName = @"unknown";
            break;
    }
    
    // DEBUG!!!!
    //            plistName = @"TestActions";
    
    NSString *plistPath = [[NSBundle mainBundle] pathForResource:plistName ofType:@"plist"];
    NSArray *content = [NSArray arrayWithContentsOfFile:plistPath];
    
    return content;
}

+ (NSDictionary *)operationItemActionIdentifierForOperationItemType:(OperationItemType)type {
    NSArray *plistContent = [OperationItemActionsReader plistContentForOperationItemType:type];
    NSDictionary *identifer = [[NSMutableDictionary alloc]init];
    
    for (NSDictionary *actionDict in plistContent) {
        [identifer setValue:[actionDict objectForKey:@"Identifier"] forKey:[actionDict objectForKey:@"Name"]];
    }
    
    return identifer;
}

@end
