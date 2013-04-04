//
//  OperationItemActionParameter.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameterValue.h"

#import "SettingsStoreUserDefaults.h"
#import "BaseOperationItem.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterComplexValue.h"

#define kKVOPath @"parameterValues"

@interface OperationItemActionParameter()
{
    NSString *_currentUpdateValue;
}
@end

@implementation OperationItemActionParameter

- (id)initWithName:(NSString *)name type:(NSString *)type andOperationItemActionParameterGroup:(OperationItemActionParameterGroup *)operationItemActionParameterGroup {
    self = [super init];
    if (self) {
        _name = name;
        if (!type) {
            _type = kStaticListParameter; // default
        } else {
            _type = type;
        }
        _operationItemActionParameterGroup = operationItemActionParameterGroup;
        _defaultValueIndex  = 0;
        _saveParameterValuesForOperationItems = YES;
        
        // only used for validation purpose (and maybe "display" invalid parameterValues)
        _validParameterValue = YES;
        // static parameters don't have spaces to quote
        _withSpacesQuoted = (![_type isEqualToString:kStaticListParameter]);
    }
    return self;
}

#pragma mark NSCopying 

- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setParameterValue: [self.parameterValue copyWithZone:zone]];
        [copy setPossibleValues:[[NSMutableArray alloc] initWithArray:self.possibleValues copyItems:YES]];
        [copy setValidationExpressions:[[NSMutableArray alloc] initWithArray:self.validationExpressions copyItems:YES]];
        
        // Set primitives
        [copy setName:self.name];
        [copy setDefaultValueIndex:self.defaultValueIndex];
        [copy setAvailableVersionRange:self.availableVersionRange];
        [copy setType:self.type];
        [copy setRequired:self.required];
        [copy setDisabled:self.disabled];
        [copy setHidden:self.hidden];
        [copy setInformation:self.information];
        [copy setSaveParameterValuesForOperationItems:self.shouldSaveParameterValuesForOperationItems];
        [copy setDataSourceKey:self.dataSourceKey];

        [copy setCustomValuesControllerName:self.customValuesControllerName];
        [copy setKeyForUserDefaults:self.keyForUserDefaults];
        [copy setRootParameter:self.rootParameter];
        [copy setValidParameterValue:self.validParameterValue];
        [copy setUpdateActionParameterValue:self.updateActionParameterValue];
        [copy setUpdatePropertyName:self.updatePropertyName];
        [copy setMaxDynamicListValueSelection:self.maxDynamicListValueSelection];
        [copy setNamelesParameter:self.namelesParameter];
        [copy setWithSpacesQuoted:self.withSpacesQuoted];
        
        // we can't make a deep copy because we have an infinite loop
        // pointer must be set from the parent (OperationItemActionParameterGroup in this case)
        // [copy setOperationItemActionParameterGroup:self.operationItemActionParameterGroup];
        
        // re-set the Pointer for children
        for (OperationItemActionParameterValue *value in ((OperationItemActionParameter *)copy).possibleValues) {
            value.operationItemActionParameter = copy;
        }
    }
    
    return copy;
}

#pragma mark - NSCoding

- (void)encodeWithCoder:(NSCoder *)encoder {
    [encoder encodeInt:self.defaultValueIndex forKey:@"defaultValueIndex"];
    [encoder encodeObject:self.name forKey:@"name"];
    [encoder encodeObject:self.possibleValues forKey:@"possibleValues"];
    [encoder encodeObject:self.availableVersionRange forKey:@"availableVersionRange"];
    [encoder encodeObject:self.type forKey:@"type"];    
    [encoder encodeBool:self.required forKey:@"required"];    
    [encoder encodeBool:self.disabled forKey:@"disabled"]; 
    [encoder encodeBool:self.hidden forKey:@"hidden"];
    [encoder encodeObject:self.information forKey:@"information"];
    [encoder encodeBool:self.saveParameterValuesForOperationItems forKey:@"saveParameterValuesForOperationItems"];            
    [encoder encodeObject:self.dataSourceKey forKey:@"dataSourceKey"];                
    [encoder encodeObject:self.validationExpressions forKey:@"validationExpressions"];                    
    [encoder encodeObject:self.customValuesControllerName forKey:@"customValuesControllerName"];
    [encoder encodeObject:self.parameterValue forKey:@"parameterValue"]; 
    [encoder encodeObject:self.keyForUserDefaults forKey:@"keyForUserDefaults"]; 
    [encoder encodeBool:self.rootParameter forKey:@"rootParameter"];
    [encoder encodeBool:self.updateActionParameterValue forKey:@"updateActionParameterValue"];
    [encoder encodeObject:self.updatePropertyName forKey:@"updatePropertyName"];
    [encoder encodeInt:self.maxDynamicListValueSelection forKey:@"maxDynamicListValueSelection"];
    [encoder encodeBool:self.namelesParameter forKey:@"namelesParameter"];
    [encoder encodeBool:self.withSpacesQuoted forKey:@"withSpacesQuoted"];
}

- (id)initWithCoder:(NSCoder *)decoder {
    if((self = [super init])) {
        self.defaultValueIndex = [decoder decodeIntForKey:@"defaultValueIndex"];
        self.name = [decoder decodeObjectForKey:@"name"];
        self.possibleValues = [decoder decodeObjectForKey:@"possibleValues"];
        self.availableVersionRange = [decoder decodeObjectForKey:@"availableVersionRange"];
        self.type = [decoder decodeObjectForKey:@"type"];
        self.required = [decoder decodeBoolForKey:@"required"];
        self.disabled = [decoder decodeBoolForKey:@"disabled"];   
        self.hidden = [decoder decodeBoolForKey:@"hidden"];
        self.information = [decoder decodeObjectForKey:@"information"];              
        self.saveParameterValuesForOperationItems = [decoder decodeBoolForKey:@"saveParameterValuesForOperationItems"];                   
        self.dataSourceKey = [decoder decodeObjectForKey:@"dataSourceKey"];                      
        self.validationExpressions = [decoder decodeObjectForKey:@"validationExpressions"];  
        self.customValuesControllerName = [decoder decodeObjectForKey:@"customValuesControllerName"];          
        self.parameterValue = [decoder decodeObjectForKey:@"parameterValue"];  
        self.keyForUserDefaults = [decoder decodeObjectForKey:@"keyForUserDefaults"];  
        self.rootParameter = [decoder decodeBoolForKey:@"rootParameter"];
        self.updateActionParameterValue = [decoder decodeBoolForKey:@"updateActionParameterValue"];
        self.updatePropertyName = [decoder decodeObjectForKey:@"updatePropertyName"];
        self.maxDynamicListValueSelection = [decoder decodeIntForKey:@"maxDynamicListValueSelection"];
        self.namelesParameter = [decoder decodeBoolForKey:@"namelesParameter"];
        self.withSpacesQuoted = [decoder decodeBoolForKey:@"withSpacesQuoted"];
    }
    return self;
}


- (NSString *)keyForUserDefaults {
    if (!_keyForUserDefaults) {
        OperationItemActionParameterGroup *paramGroup = self.operationItemActionParameterGroup;
        OperationItemAction *action = paramGroup.operationItemAction;
        
        // set the the parameter key
        BaseOperationItem *operationItem;
        
        // if single select, we remember the choices for this item
        if (action.operationItems.count == 1) {
            operationItem = [paramGroup.operationItemAction.operationItems objectAtIndex:0];
        }
        
        // key with (operationItem) action and parameter specific data, to identify in userDefaults
        // only if er have operationItems, get a key back!
        if (action.operationItems.count) {
            _keyForUserDefaults = [self generateKeyForCurrentParameterWithAction:paramGroup.operationItemAction andOperationItem:operationItem];
        }
    }

    return _keyForUserDefaults;    
}

#pragma mark -
- (NSString *)generateKeyForCurrentParameterWithAction:(OperationItemAction *)action 
                                      andOperationItem:(BaseOperationItem *)operationItem {
    NSString *result = @"";
    
    // if single select, we remember the choices for this item
    if (operationItem) {
        result = operationItem.title;            
    }
    
    // no space lowercase
    result = [Common stringWithOutSpaces : [[result stringByAppendingFormat:@"%@%@", action.name, self.name] lowercaseString]];
    
    //    XLog(@"Key = %@", result);
    return result;
}

- (OperationItemActionParameter *)operationItemActionParameterWithValue:(OperationItemActionParameter *)param {
    OperationItemActionParameter *result;
  
    // no value, no cookies
    if (!param.parameterValue) {
        return param;
    }
    
    // if we find the parameter in the saved values, choose this one
    NSUInteger foundIdx = [self.parameterValue.operationItemActionParameters 
                           indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
        if ([param  isEqual:obj]) {
            *stop = YES;
            return YES;
        }
        return NO;
    }];
    
    if (foundIdx < self.parameterValue.operationItemActionParameters.count) {
        result = [self.parameterValue.operationItemActionParameters objectAtIndex:foundIdx];
    } else {
        param.parameterValue = nil;
        result = param;
    }

    return result;
}

- (OperationItemActionParameterComplexValue *)parameterValue {
    if (!_parameterValue) {
        _parameterValue = [[OperationItemActionParameterComplexValue alloc] init];
        
        if (self.saveParameterValuesForOperationItems 
            && self.isRootParameter
            && !(_parameterValue.operationItemActionParameters 
                 && _parameterValue.operationItemActionParameterValues))
        {
            OperationItemActionParameter *defrostedParam = [self loadFromUserDefault];
            if (defrostedParam) {
                defrostedParam.possibleValues = self.possibleValues;
                [self parameterValueWithDefrostedParameter:defrostedParam];
            }
        } else if (self.isUpdateActionParameterValue) {
            _parameterValue = [self parameterValueFromOperationItem];
        }
    }
    
    // Default is set if required param and no value set (of course not on dynamic values)
    if (self.isRequired
        && !_parameterValue.operationItemActionParameterValue
        && ![Common string:self.type isEqualToString:kDynamicListParameter]) {
        _parameterValue.operationItemActionParameterValue = self.operationItemActionParameterDefaultValue;
    }
    
    return _parameterValue;
}

- (OperationItemActionParameterComplexValue *)parameterValueWithDefrostedParameter:(OperationItemActionParameter *)defrostedParam {
        // first check "normal" values
        for (OperationItemActionParameterValue *value in defrostedParam.parameterValue.operationItemActionParameterValues) {
            OperationItemActionParameterValue *newValue = [self operationItemActionParameterValueFromFrozenValue:value];
            if (newValue) {
                if (!_parameterValue.operationItemActionParameterValues) {
                    _parameterValue.operationItemActionParameterValues = [[NSMutableArray alloc] init];
                }
                [_parameterValue.operationItemActionParameterValues addObject:newValue];                    
            }
        }
    
        // now check subParameterValues
        for (OperationItemActionParameter *defrostedSubParam in defrostedParam.parameterValue.operationItemActionParameters) {
            NSUInteger foundIdx = [defrostedParam.possibleValues indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                if ([defrostedSubParam  isEqual: ((OperationItemActionParameterValue *) obj).content]) {
                    *stop = YES;
                    return YES;
                }
                return NO;
            }];
            
            if (foundIdx < defrostedParam.possibleValues.count) {
                OperationItemActionParameter *foundPossibleParameter =  ((OperationItemActionParameterValue *)[defrostedParam.possibleValues objectAtIndex:foundIdx]).content;
                
                // clean param, don't trust frosted objects, make a "clean" copy
                OperationItemActionParameter *newParam = [foundPossibleParameter copy];
                newParam.parameterValue = [[OperationItemActionParameterComplexValue alloc] init];
                
                newParam.parameterValue =  [newParam parameterValueWithDefrostedParameter:defrostedSubParam];
                
                if (!_parameterValue.operationItemActionParameters) {
                    _parameterValue.operationItemActionParameters = [[NSMutableArray alloc] init];
                }
                
                [_parameterValue.operationItemActionParameters addObject:newParam];
            }
        }
    return _parameterValue;
}

- (OperationItemActionParameterValue *)operationItemActionParameterValueFromFrozenValue:(OperationItemActionParameterValue *)frozenValue {
    OperationItemActionParameterValue *result;
    
    // we have configured list of possible values and have to make sure, that the frozen object is still in that list
    // if we are a customControl, we do not validate these values, because it's also possible, that the custom control use
    // additional values which are not defined and therefore could not be validated. Same for custom cell values.
    if (self.possibleValues.count > 0
        && !self.customValuesControllerName
        && !frozenValue.customCellName) {
        // find value in possibleValuesList
        NSUInteger foundIdx = [self.possibleValues indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
            if ([frozenValue  isEqual:obj]) {
                *stop = YES;
                return YES;
            }
            return NO;
        }];
        
        if (foundIdx < self.possibleValues.count) {
            result = [self.possibleValues objectAtIndex:foundIdx];
        }
    } else {
        // we are manualy typed, let's build a stabil object (don't trust frozen objects)
        result = [[OperationItemActionParameterValue alloc] initWithType:self.type content:frozenValue.content andOperationItemActionParameter:self]; 
    }
    return result;
}

- (OperationItemActionParameterComplexValue *)parameterValueFromOperationItem {
    if (!self.isRootParameter || self.operationItems.count == 0) {
        return nil;
    }
    
    OperationItemActionParameterComplexValue *result = [[OperationItemActionParameterComplexValue alloc] init];
    BaseOperationItem *currentOperationItem = [self.operationItems objectAtIndex:0];
    
    NSString *currentValue;
    
    if (self.updatePropertyName) {
        @try {
            id propVal = [currentOperationItem valueForKeyPath:self.updatePropertyName];
            if ([propVal isEqual:[NSNumber numberWithInt:NSNotFound]]
                || [propVal isEqual:NSDecimalNumber.maximumDecimalNumber]) {
                currentValue = nil;
            } else {
                currentValue = [Common convertToString:[currentOperationItem valueForKeyPath:self.updatePropertyName]];
            }
        } @catch (NSException *ex) {
            // - @"NSUnknownUserInfoKey": the key that was used in the failed KVC message.
            if ([[ex name] isEqualToString:NSUndefinedKeyException]) {
                XLog(@"We misspelled property '%@'. Reason:%@", [ex.userInfo objectForKey:@"NSUnknownUserInfoKey"], ex.reason);
            } else {
                @throw;
            }
        }
    }

    if (!currentValue) {
        return result;
    }

    BOOL addMultible = NO;
    NSArray *values;
    
    if ([Common string:self.type isEqualToString:kDynamicListParameter]) {
        // we have to check, if there are multiple values
        values = [currentValue componentsSeparatedByString:@","];
        addMultible = values.count > 0;
    }
    
    if (addMultible) {
        result.operationItemActionParameterValues = [[NSMutableArray alloc] init];
        for (NSString *newVal in values) {
            OperationItemActionParameterValue *paramVal = [[OperationItemActionParameterValue alloc] initWithType:self.type content:newVal andOperationItemActionParameter:self];
            [result.operationItemActionParameterValues addObject:paramVal];
        }
    } else {
        // check bool "List"
        if ([self isBooleanListParameter]) {
            currentValue = [self convertStringValueToListEntry:currentValue];
        }
        
        OperationItemActionParameterValue *paramVal = [[OperationItemActionParameterValue alloc] initWithType:self.type content:currentValue andOperationItemActionParameter:self];
        result.operationItemActionParameterValue = paramVal;
    }
    
    return result;
}

- (OperationItemActionParameter *)loadFromUserDefault {
    if (!self.isRootParameter) {
        return nil;
    }
    
    OperationItemActionParameter *result;
    NSString *key = [self keyForUserDefaults];
    if (key) {
        NSData *myEncodedObject = [[SettingsStoreUserDefaults sharedStore]
                                   objectForKey:key];
        if (myEncodedObject && [myEncodedObject isKindOfClass:[NSData class]]) {
            id unarchived = [NSKeyedUnarchiver unarchiveObjectWithData: myEncodedObject];
            if ([unarchived isKindOfClass:[OperationItemActionParameter class]]) {
                result = (OperationItemActionParameter *) unarchived;
                result.operationItemActionParameterGroup = self.operationItemActionParameterGroup;
            }
        }
    }
    return result;
}

- (void)cleanValues {
    if (!self.hasValidParameterValue) {
        self.parameterValue.operationItemActionParameterValue = nil;
        if (!self.isRequired) {
            self.validParameterValue = YES;
        }
    }

    if (!self.parameterValue.operationItemActionParameterValue) {
        self.parameterValue.operationItemActionParameters = nil;
    }
}

- (void)deleteUserDefaultData {
    [[SettingsStoreUserDefaults sharedStore] 
     setObject:nil forKey:[self keyForUserDefaults]];
}

- (void)saveAsUserDefault {
    [self cleanValues];
    NSString *key = [self keyForUserDefaults];
    if (key) {
        NSData *myEncodedObject = [NSKeyedArchiver archivedDataWithRootObject:self];
        [[SettingsStoreUserDefaults sharedStore]
         setObject:myEncodedObject forKey:key];
        [[SettingsStoreUserDefaults sharedStore] synchronize];
    }
}

- (BOOL)isManualParameterType {
    return ([Common string:self.type isEqualToString:kNumericParameter]
            ||
            [Common string:self.type isEqualToString:kStringParameter]
            ||
            [Common string:self.type isEqualToString:kTextParameter]);
}

- (BOOL)isUpdateMode {
    return self.isUpdateActionParameterValue && self.operationItems.count == 1;
}

- (BOOL)hasContent {
    return self.content != nil;
}

- (id)content {
    return self.parameterValue.operationItemActionParameterValue.content;
}

- (void)setContent:(id)content {
    if (!self.parameterValue.operationItemActionParameterValue) {
        OperationItemActionParameterValue *val = [[OperationItemActionParameterValue alloc] initWithType:self.type content:content andOperationItemActionParameter:self];
        self.parameterValue.operationItemActionParameterValue = val;
    }

    if (!content) {
        self.parameterValue.operationItemActionParameterValue = nil;
    } else {
        self.parameterValue.operationItemActionParameterValue.content = content;
    }
}

- (NSString *)currentUpdateValue {
    if (!_currentUpdateValue) {
        if (self.updatePropertyName) {
            @try {
                _currentUpdateValue = [Common convertToString:[[self.operationItems objectAtIndex:0] valueForKeyPath:self.updatePropertyName]];
                if ([self isBooleanListParameter]) {
                    _currentUpdateValue = [self convertStringValueToListEntry:[Common convertToString:_currentUpdateValue]];
                }
                if ([_currentUpdateValue isEqualToString:[[NSNumber numberWithInt:NSNotFound] stringValue]]
                    || [_currentUpdateValue isEqualToString:[NSDecimalNumber.maximumDecimalNumber stringValue]]) {
                    _currentUpdateValue = nil;
                }
            } @catch (NSException *ex) {
                // - @"NSUnknownUserInfoKey": the key that was used in the failed KVC message.
                if ([[ex name] isEqualToString:NSUndefinedKeyException]) {
                    XLog(@"We misspelled property '%@'. Reason:%@", [ex.userInfo objectForKey:@"NSUnknownUserInfoKey"], ex.reason);
                } else {
                    @throw;
                }
            }
        }
    }

    return _currentUpdateValue;
}

- (NSString *)executionCommandWithString:(NSString *)result andParameter:(OperationItemActionParameter *)parameter{

    // first all undefined values for custom controls. 
    if (parameter.customValuesControllerName) {
        for (OperationItemActionParameterValue *customVal in parameter.parameterValue.operationItemActionParameterValues) {
            // check if predefined
            if (![parameter.visiblePossibleValues containsObject:customVal]) {
                // if not, add it
                if (customVal.content) {
                    result = [NSString stringWithFormat:@"%@=%@", parameter.name, customVal.content];
                }
            }
        }
    }

    BOOL hasChangedValue = NO;
    // if parameter is static list (we have pre-defined values) , then we have to check if values still valid.
    if (parameter.visiblePossibleValues.count && ![Common string:parameter.type isEqualToString:kDynamicListParameter]) {
        for (OperationItemActionParameterValue *value in parameter.visiblePossibleValues) {
            
            // if possible Value contains param, proceed with parameter 
            if ([value.content isKindOfClass:[OperationItemActionParameter class]]) {
                OperationItemActionParameter *possibleParam = value.content;
                
                NSUInteger foundIdx = [parameter.parameterValue.operationItemActionParameters indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                    if ([possibleParam  isEqual:obj]) {
                        *stop = YES;
                        return YES;
                    }
                    return NO;
                }];
                
                if (foundIdx < parameter.parameterValue.operationItemActionParameters.count) {
                    OperationItemActionParameter *param =[parameter.parameterValue.operationItemActionParameters objectAtIndex:foundIdx];
                    NSString *loopResult = [param executionCommandWithString:nil andParameter:param];
                    if (loopResult) {
                        result = [result stringByAppendingFormat:@" %@", loopResult];
                    }
                }
            } else {
                NSString *content;
                
                // first find "normal" values with content
                if (!value.customCellName) {
                    NSUInteger foundIdx = [parameter.parameterValue.operationItemActionParameterValues indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                        if ([value  isEqual:obj]) {
                            *stop = YES;
                            return YES;
                        }
                        return NO;
                    }];
                    
                    if (foundIdx != NSNotFound) {
                        OperationItemActionParameterValue *valueWithContent = [parameter.parameterValue.operationItemActionParameterValues objectAtIndex:foundIdx];
                        // we should have a string!
                        content = (parameter.withSpacesQuoted)
                            ? [Common stringWithSpacesQuoted:valueWithContent.content] : valueWithContent.content;
                    }    
                } else { // custom cells are responsable for there content. they are not pre-defined
                    content = parameter.content;
                }
                
                if (parameter.isUpdateMode) {
                    if ([Common string:content isEqualToString:self.currentUpdateValue]) {
                        content = nil;
                    }
                }

                if (content) {
                    if (parameter.isNamelesParameter) {
                        result = content;
                    } else {
                        result = [NSString stringWithFormat:@"%@=%@", parameter.name, content];
                    }
                }
            }
        }

        // if we are in "update mode", check if any value is empty and original not. so we make sure, that we update an empty value (delete)
        if (parameter.isUpdateMode) {
            if (parameter.currentUpdateValue) {
                // if value empty, use default value (if it wasn't set before)
                if (!parameter.parameterValue.operationItemActionParameterValues.count
                    && ![Common string:parameter.currentUpdateValue isEqualToString:self.operationItemActionParameterDefaultValue.content]
                    ){
                    result = [NSString stringWithFormat:@"%@=%@", parameter.name,
                              self.operationItemActionParameterDefaultValue.content];
                } 
            } 
        }
    } else {
        // Parameter Values are not pre-defined and so, we don't need to check if they are in the list of possible values
        NSMutableArray *parameterValues = [[NSMutableArray alloc] init];
        
        for (OperationItemActionParameterValue *value in parameter.parameterValue.operationItemActionParameterValues) {
            NSString *content = value.content;
            // handle update mode for single not pre-defined values
            // Check if equal
            if (parameter.isUpdateMode && ![Common string:parameter.type isEqualToString:kDynamicListParameter]) {
                // > no: [Common string:content isEqualToString:parameter.currentUpdateValue]
                // we have to use casesensitive string compare!
                if ([content isEqualToString:parameter.currentUpdateValue]) {
                    content = nil;
                }
            }
            
            if (content) {
                [parameterValues addObject:content];
            }
        }

        // if we are in "update mode" and have at least one change in a dynamic list
        // we have to update the whole dynamic values
        // otherwise we just clear the values, because they are the same - nothing to update
        // handle updatemode for multible values
        if (parameter.isUpdateMode) {
            if (parameter.currentUpdateValue) {
                if (!parameter.parameterValue.operationItemActionParameterValues.count){
                    [parameterValues addObject:@"\"\""];
                } else {
                    if ([Common string:parameter.type isEqualToString:kDynamicListParameter]) {
                        NSArray *values = [self.currentUpdateValue componentsSeparatedByString:@","];
                        
                        if (values.count) {
                            // if we have different array sizes > change
                            if (values.count != parameter.parameterValue.operationItemActionParameterValues.count) {
                                hasChangedValue = YES;
                            } else {
                                // check if value is in the array > no change, if the value is not in the array > change
                                for (OperationItemActionParameterValue *value in parameter.parameterValue.operationItemActionParameterValues) {
                                    NSString *content = value.content;
                                    if ([values indexOfObject:content] == NSNotFound) {
                                        hasChangedValue = YES;
                                        break;
                                    }
                                }
                            }
                            
                            if (!hasChangedValue) {
                                parameterValues = [[NSMutableArray alloc] init];
                            }
                        }
                    }
                }
            }
        }
        
        if ([parameterValues count] > 0) {
            NSString *values = [parameterValues componentsJoinedByString:@","];
            NSString *value = (parameter.withSpacesQuoted)
                                ? [Common stringWithSpacesQuoted:values] : values;
            if (parameter.isNamelesParameter) {
                result = value;
            } else {
                result = [NSString stringWithFormat:@"%@=%@", self.name, value];
            }
        } else {
            // we have a "delete update"
            if (hasChangedValue) {
                result = [NSString stringWithFormat:@"%@=%@", self.name, @"\"\""];
            }
        }
    }
    
    return result;
}

- (NSString *)executionCommand {
    return [self executionCommandWithString:nil andParameter:self];
}

- (BOOL)disabled {
    if (self.possibleValues.count > 0 && self.visiblePossibleValues.count == 0) {
        _disabled = YES;
    }
    return _disabled;
}

- (void)setDisabled:(BOOL)disabled {
    _disabled = disabled;
    if (_disabled) {
        self.parameterValue = nil;
    }
}

- (NSArray *)visiblePossibleValues {
    NSMutableArray *visibleValues = [[NSMutableArray alloc] init];
    for (OperationItemActionParameterValue *opVal in self.possibleValues) {
        if (!opVal.isHidden) {
            [visibleValues addObject:opVal];
        }
    }
    return visibleValues;
}

- (OperationItemActionParameterValue *)operationItemActionParameterValidValueAtIndex:(NSUInteger)index {
    if (self.visiblePossibleValues && (index < self.visiblePossibleValues.count)) {
        return [[self visiblePossibleValues] objectAtIndex:index];
    }
    return nil;
}

- (OperationItemActionParameterValue *)operationItemActionParameterDefaultValue {
    if (self.defaultValueIndex >= 0 
        && (self.defaultValueIndex < self.visiblePossibleValues.count)) {
        OperationItemActionParameterValue *value =  [[self visiblePossibleValues] objectAtIndex:[self defaultValueIndex]];
        if (value.isHidden) {
            return nil;
        }
        return value;
    }
    return nil;
}

- (OperationItemActionParameterValue *)operationItemActionValueWithContent:(NSString *)content {
    OperationItemActionParameterValue *result;
    // if found in possible Values, use this, else create one
    for (OperationItemActionParameterValue *val in self.possibleValues) {
        if ([val.content isKindOfClass:[NSString class]]
            && [Common string:val.content isEqualToString:content]) {
            result = val;
            break;
        }
    }
    
    if (!result) {
        result = [[OperationItemActionParameterValue alloc] initWithType:self.type
                                                                 content:content
                                         andOperationItemActionParameter:self];
    }

    return result;
}

- (void)operationItemActionValueWithContent:(NSString *)content isVisible:(BOOL)isVisible {
    OperationItemActionParameterValue *value = [self operationItemActionValueWithContent:content];
    value.hidden = !isVisible;
}

- (NSArray *)operationItems {
    return self.operationItemActionParameterGroup.operationItemAction.operationItems;
}

- (NSString *)convertStringValueToListEntry:(NSString *)value {
    if (value) {
        return (([value isEqualToString:@"1"]) ? @"Yes" : @"No");
    } else {
        return nil;
    }
}

- (BOOL)isBooleanListParameter {
    BOOL isBool = (self.possibleValues.count == 2);
    for (OperationItemActionParameterValue *val in self.possibleValues) {
        isBool &= [Common string:val.content isEqualToString:@"Yes"]
        || [Common string:val.content isEqualToString:@"No"];
    }
    return isBool;
}

#pragma mark -

- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:[OperationItemActionParameter class]]) {
        return NO;
    }

    OperationItemActionParameter *param = object;
    
    BOOL result = [self.type isEqualToString:param.type];
    result &= [self.name isEqual:param.name];
    
    return result;
}

- (NSString *)description {
    return [NSString stringWithFormat:@"\nName:%@\nValues:%d\nSubParameterValues:%d\n", self.name, [_parameterValue.operationItemActionParameterValues count], [_parameterValue.operationItemActionParameters count]];
}

@end
