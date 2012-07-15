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
#import "OperationItem.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterComplexValue.h"

#define kKVOPath @"parameterValues"

@implementation OperationItemActionParameter

@synthesize operationItemActionParameterGroup = _operationItemActionParameterGroup;

@synthesize defaultValueIndex = _defaultValueIndex;
@synthesize name = _name;
@synthesize possibleValues = _possibleValues;
@synthesize availableVersionRange = _availableVersionRange;
@synthesize type = _type;
@synthesize required = _required;
@synthesize disabled = _disabled;
@synthesize hidden = _hidden;
@synthesize information = _information;
@synthesize saveParameterValuesForOperationItems = _saveParameterValuesForOperationItems;
@synthesize dataSourceKey = _dataSourceKey;
@synthesize validationExpression = _validationExpression;
@synthesize customValuesControllerName = _customValuesControllerName;
@synthesize parameterValue = _parameterValue;

- (id)initWithName:(NSString *)name type:(NSString *)type andOperationItemActionParameterGroup:(OperationItemActionParameterGroup *)operationItemActionParameterGroup {
    self = [super init];
    if (self) {
        _name = name;
        _type = type;
        _operationItemActionParameterGroup = operationItemActionParameterGroup;
        _defaultValueIndex  = 0;
        _required = NO;
        _disabled = NO;
        _hidden = NO;
        _saveParameterValuesForOperationItems = YES;
        _parameterValue = [[OperationItemActionParameterComplexValue alloc] init];
    }
    return self;
}

#pragma mark NSCopying 

- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setPossibleValues:[[NSMutableArray alloc] initWithArray:self.possibleValues copyItems:YES]];
      //  [copy setParameterValues:[[NSMutableArray alloc] initWithArray:self.parameterValues copyItems:YES]];
         // we don't want a copy of the pointer
        [copy setOperationItemActionParameterGroup:self.operationItemActionParameterGroup];
        [copy setParameterValue:[self.parameterValue copyWithZone:zone]];
        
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
        [copy setValidationExpression:self.validationExpression];
        [copy setCustomValuesControllerName:self.customValuesControllerName];
//        XLog(@"copy : %@", [copy name]);        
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
    [encoder encodeObject:self.validationExpression forKey:@"validationExpression"];                    
    [encoder encodeObject:self.customValuesControllerName forKey:@"customValuesControllerName"];
    [encoder encodeObject:self.parameterValue forKey:@"parameterValue"];    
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
        self.validationExpression = [decoder decodeObjectForKey:@"validationExpression"];  
        self.customValuesControllerName = [decoder decodeObjectForKey:@"customValuesControllerName"];          
        self.parameterValue = [decoder decodeObjectForKey:@"parameterValue"];               
    }
    return self;
}


#pragma mark -

- (NSString *)keyForCurrentParameter {
    OperationItemActionParameterGroup *group = self.operationItemActionParameterGroup;
    OperationItemAction *action = group.operationItemAction;
    NSString *result = @"";
    
    // if single select, we remember the choices for this item
    if ([action.operationItems count] == 1) {
        result = [[action.operationItems objectAtIndex:0] title];            
    }
    
    //no space lowercase
    result = [[[result stringByAppendingFormat:@"%@%@",action.name, self.name] lowercaseString] 
              stringByReplacingOccurrencesOfString:@" " withString:@""];
    
    //    XLog(@"Key = %@", result);
    return result;
}

- (OperationItemActionParameter *)operationItemActionParameterWithValue:(OperationItemActionParameter *)param {
    OperationItemActionParameter *result;
    
    // if we find the parameter in the saved values, chosse this one
    NSUInteger foundIdx = [_parameterValue.operationItemActionParameters 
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
        result = param;
    }
    
    return result;
}

- (OperationItemActionParameterComplexValue *)parameterValue {
    if (self.saveParameterValuesForOperationItems 
        && !(_parameterValue.operationItemActionParameters && _parameterValue.operationItemActionParameterValues)) {
        OperationItemActionParameter *defrostedParam = [self loadFromUserDefault];
        if (defrostedParam) {
            defrostedParam.possibleValues = self.possibleValues;
            return [self parameterValueWithDefrostedParameter:defrostedParam];    
        }
    }
    
    return _parameterValue;
}

- (OperationItemActionParameterComplexValue *)parameterValueWithDefrostedParameter:(OperationItemActionParameter *)defrostedParam {
        // first check "normal" values
    
        for (OperationItemActionParameterValue *value in defrostedParam.parameterValue.operationItemActionParameterValues) {
           // XLog(@"defrosted value = %@", value.content);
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
//                XLog(@"**** about to add parameter:%@ with value from:%@", newParam.name, defrostedParam.name);
                
                if (!_parameterValue.operationItemActionParameters) {
                    _parameterValue.operationItemActionParameters = [[NSMutableArray alloc] init];
                }
                
                [_parameterValue.operationItemActionParameters addObject:newParam];
            }
        }
    return _parameterValue;
}

- (OperationItemActionParameterValue *)operationItemActionParameterValueFromFrozenValue:(OperationItemActionParameterValue *)frozenValue {
//    XLog();
    
    OperationItemActionParameterValue *result;
    
    // we have configured list of possible values and have to make sure, that the frozen object is still in that list
    if (self.possibleValues.count > 0) {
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
        // we need one aditional setting from parameter. Everything else should be calculated at runtime ;)
        result.required = self.required;
    }
    return result;
}

- (OperationItemActionParameter *)loadFromUserDefault {
    OperationItemActionParameter *result;
    NSData *myEncodedObject = [[SettingsStoreUserDefaults sharedStore] 
                               objectForKey:[self keyForCurrentParameter]];
    if (myEncodedObject && [myEncodedObject isKindOfClass:[NSData class]]) {
        id unarchived = [NSKeyedUnarchiver unarchiveObjectWithData: myEncodedObject];
        if ([unarchived isKindOfClass:[OperationItemActionParameter class]]) {
            result = (OperationItemActionParameter *) unarchived;
        }
    }
    //    XLog(@"ParameterName : %@ with key %@", result.name, [self keyForCurrentParameter]);
    return result;
}

- (void)cleanNilValuesWithParameter:(OperationItemActionParameter *)parameter {
    for (OperationItemActionParameterValue *value in parameter.parameterValue.operationItemActionParameterValues) {
        if (!value.content) {
            [parameter.parameterValue.operationItemActionParameterValues removeObject:value];
        }
    }
    for (OperationItemActionParameter *param in parameter.parameterValue.operationItemActionParameters) {
        [parameter cleanNilValuesWithParameter:param];
        if (!param.parameterValue.operationItemActionParameterValue) {
            [parameter.parameterValue.operationItemActionParameters removeObject:param];
        }
    }
}

- (void)deleteUserDefaultData {
    [[SettingsStoreUserDefaults sharedStore] 
     setObject:nil forKey:[self keyForCurrentParameter]];
}

- (void)saveAsUserDefault {
    //    XLog(@"ParameterName : %@ with key %@", self.name, [self keyForCurrentParameter]);
    [self cleanNilValuesWithParameter:self];
    NSData *myEncodedObject = [NSKeyedArchiver archivedDataWithRootObject:self];
    [[SettingsStoreUserDefaults sharedStore] 
     setObject:myEncodedObject forKey:[self keyForCurrentParameter]];
}

- (BOOL)isManualParameterType {
    return ([[self type] isEqualToString:kNumericParameter]
            ||
            [[self type] isEqualToString:kStringParameter]);
}

- (NSString *)executionCommandWithString:(NSString *)string andParameter:(OperationItemActionParameter *)parameter{
    NSString *result = string;

    // if parameter is static list , then we have to check if values still valid.
    if ([parameter.type isEqualToString:kStaticListParameter]) {
        for (OperationItemActionParameterValue *value in parameter.possibleValues) {
            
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
                    XLog(@"Entering loop with param: %@", param.name);
                    result = [param executionCommandWithString:result andParameter:param];
                    XLog(@"with result: %@", result);
                }
            } else {
                OperationItemActionParameterValue *valueWithContent;
                
                // first find "normal" values with content
                NSUInteger foundIdx = [parameter.parameterValue.operationItemActionParameterValues indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                    if ([value  isEqual:obj]) {
                        *stop = YES;
                        return YES;
                    }
                    return NO;
                }];
                
                if (foundIdx < parameter.parameterValue.operationItemActionParameterValues.count) {
                    valueWithContent = [parameter.parameterValue.operationItemActionParameterValues objectAtIndex:foundIdx];
                    
                    // we should have a "normal" Value (string!)
                    NSString *content = valueWithContent.content;

                    if (content) {
                        content = [Common stringWithSpacesQuoted:content];
                        result = [NSString stringWithFormat:@"%@=%@", parameter.name, content];
                    }
                }
            }
        }
    } else {
        // Parameter Values are not pre-defined and so, we don't need to check if they are in the list of possible values
        NSMutableArray *tmpArray = [[NSMutableArray alloc] init];
        for (OperationItemActionParameterValue *value in parameter.parameterValue.operationItemActionParameterValues) {
            NSString *content = value.content;
            if (content) {
                // word with spaces > use ""
                content = [Common stringWithSpacesQuoted:content];
                [tmpArray addObject:content];
            }
        }
        
        if ([tmpArray count] > 0) {
            result = [NSString stringWithFormat:@"%@=%@", self.name, [tmpArray componentsJoinedByString:@","]];
        }
    }
    
    if (string) {
        result = [string stringByAppendingFormat:@" %@", result];
    }
    
    return result;
}


- (NSString *)executionCommandWithString_old:(NSString *)string {
    NSString *result;

    NSMutableArray *tmpArray = [[NSMutableArray alloc] init];

    for (OperationItemActionParameterValue *value in self.parameterValue.operationItemActionParameterValues) {
        NSString *content = value.content;
//        XLog(@"adding content :%@", content);
        
        if (content) {
            // word with spaces > use ""
            if ([content componentsSeparatedByString:@" "].count > 1) {
                content = [NSString stringWithFormat:@"\"%@\"", content];
            }
            [tmpArray addObject:content];
        }
    }
    
    if ([tmpArray count] > 0) {
        result = [NSString stringWithFormat:@"%@=%@", self.name, [tmpArray componentsJoinedByString:@","]];
    }
    
    for (OperationItemActionParameter *param in self.parameterValue.operationItemActionParameters) {
        result = [param executionCommandWithString_old:result];
    }
    
    if (string) {
        result = [string stringByAppendingFormat:@" %@", result];
    }
    
    return result;
}

- (NSString *)executionCommand {
//    return [self executionCommandWithString_old:nil];
    return [self executionCommandWithString:nil andParameter:self];
}

- (BOOL)isDisabled {
//    XLog(@"self.possibleValues.count > 0 = %d / self.validPossibleValues.count == 0 = %d", 
//         self.possibleValues.count, self.validPossibleValues.count);
    
    if (self.possibleValues.count > 0 && self.validPossibleValues.count == 0) {
        _disabled = YES;
    }
    return _disabled;
}

- (void)clearValues {
    self.parameterValue.operationItemActionParameterValues = nil;
    self.parameterValue.operationItemActionParameters = nil;
}

- (void)setDisabled:(BOOL)disabled {
    _disabled = disabled;
    if (_disabled) {
        [self clearValues];
    }
}

- (NSArray *)validPossibleValues {
    NSMutableArray *valid = [[NSMutableArray alloc] init];
    for (OperationItemActionParameterValue *opVal in self.possibleValues) {
        if ([opVal.content isKindOfClass:[OperationItemActionParameter class]]) {
            [valid addObject:opVal];
        } else {
            if (!opVal.isHidden) {
                [valid addObject:opVal];
            }    
        }
    }
    return valid;
}

- (OperationItemActionParameterValue *)operationItemActionParameterValueAtIndex:(NSUInteger)index {
    if (self.possibleValues && (index < self.possibleValues.count)) {
        return [[self possibleValues] objectAtIndex:index];
    }
    return nil;
}

- (OperationItemActionParameterValue *)operationItemActionParameterValidValueAtIndex:(NSUInteger)index {
    if (self.validPossibleValues && (index < self.possibleValues.count)) {
        return [[self validPossibleValues] objectAtIndex:index];
    }
    return nil;
}

- (OperationItemActionParameterValue *)operationItemActionParameterDefaultValue {
    if (self.defaultValueIndex >= 0 
        && (self.defaultValueIndex < self.possibleValues.count)) {
        OperationItemActionParameterValue *value =  [[self possibleValues] objectAtIndex:[self defaultValueIndex]];
        if (value.isHidden) {
            return nil;
        }
        return value;
    }
    return nil;
}


- (NSString *)description {
    return [NSString stringWithFormat:@"\nName:%@\nValues:%d\nSubParameterValues:%d\n", self.name, [self.parameterValue.operationItemActionParameterValues count], [self.parameterValue.operationItemActionParameters count]];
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


@end
