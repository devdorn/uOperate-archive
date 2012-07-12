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

- (OperationItemActionParameterComplexValue *)parameterValue {
    // only if "savable" and no current parameter values
    if (self.saveParameterValuesForOperationItems 
        && !(_parameterValue.operationItemActionParameters 
             && _parameterValue.operationItemActionParameterValues)) {
            OperationItemActionParameter *savedParam = [self loadFromUserDefault];
//            XLog(@"\n\nsavedParam.parameterValue.operationItemActionParameterValue = %@\n\n", savedParam.parameterValue.operationItemActionParameterValue);

            for (OperationItemActionParameterValue *value in savedParam.parameterValue.operationItemActionParameterValues) {
                // we have configured list of possible values and have to make sure, that the frozen object is still in that list
                if (self.possibleValues.count > 0) {
                    // find value in possibleValuesList
                    NSUInteger foundIdx = [self.possibleValues indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                        if ([value  isEqual:obj]) {
                            *stop = YES;
                            return YES;
                        }
                        return NO;
                    }];
                    
                    if (foundIdx < self.possibleValues.count) {
                        // add value from possible values list. we need the current state of the valueObject (don't trust frozen objects)
                        if (!_parameterValue.operationItemActionParameterValues) {
                            _parameterValue.operationItemActionParameterValues = [[NSMutableArray alloc] init];
                        }
                        [_parameterValue.operationItemActionParameterValues addObject:[self.possibleValues objectAtIndex:foundIdx]];
                    }
                } else {
                    // we are manualy typed, let's build a stabil object (don't trust frozen objects)
                    OperationItemActionParameterValue *newVal = [[OperationItemActionParameterValue alloc] initWithType:self.type content:value.content andOperationItemActionParameter:self]; 
                    // we need one aditional setting from parameter. Everything else should be calculated at runtime ;)
                    newVal.required = self.required;
                    if (!_parameterValue.operationItemActionParameterValues) {
                        _parameterValue.operationItemActionParameterValues = [[NSMutableArray alloc] init];
                    }
                    [_parameterValue.operationItemActionParameterValues addObject:newVal];
                }
            }
        }
    
    return _parameterValue;
}

//- (NSMutableArray *)parameterValues {
//    // TBD > do Archiving!!
//    
//    // only if "savable" and no current parameter values
//    if (self.saveParameterValuesForOperationItems && !_parameterValues) {
//        // get the saved value for the current parameter value
//        id savedContent = [[SettingsStoreUserDefaults sharedStore] 
//                           objectForKey:[self keyForCurrentParameter]];            
//        if (savedContent) {
//            if ([savedContent isKindOfClass:[NSString class]]) {
//                NSArray *savedContents = [savedContent componentsSeparatedByString:@","];
//                // check all saved contents (note, if multiple selection, values must be saved comma sep.
//                for (NSString *content in savedContents) {
//                    // handle multiple values
//                    if ([self.possibleValues count] > 0) {
//                        _parameterValues = [[NSMutableArray alloc] init];
//                        
//                        // find value in possibleParameterList
//                        NSUInteger foundIdx = [self.possibleValues indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
//                            if ([obj class] == [OperationItemActionParameterValue class]) {
//                                if ([[(OperationItemActionParameterValue *)obj content] isEqual:content]) {
//                                    *stop = YES;
//                                    return YES;
//                                }
//                            }
//                            return NO;
//                        }];
//                        
//                        if (foundIdx < self.possibleValues.count) {
//                            OperationItemActionParameterValue *value = [self.possibleValues objectAtIndex:foundIdx];                        
//                            // add value
//                            [_parameterValues addObject:value];
//                            //                        XLog(@"found content %@ for key %@", value.content, [self keyForCurrentParameter]);
//                        }
//                    } else {
//                        // generate and set saved single value
//                        OperationItemActionParameterValue *value = [[OperationItemActionParameterValue alloc] initWithType:self.type content:content andOperationItemActionParameter:self]; 
//                        value.required = self.required;
//                        if (!_parameterValues) {
//                            _parameterValues = [[NSMutableArray alloc] init];
//                        }
//                        [_parameterValues addObject:value];
//                        //                    XLog(@"found content %@ for key %@", self.parameterValue.content, [self keyForCurrentParameter]);
//                    }
//                }
//            } else { // no string representation
//                OperationItemActionParameterValue *value = [[OperationItemActionParameterValue alloc] initWithType:self.type content:savedContent andOperationItemActionParameter:self]; 
//                value.required = self.required;
//                if (!_parameterValues) {
//                    _parameterValues = [[NSMutableArray alloc] init];
//                }
//                [_parameterValues addObject:value];
//            }
//        }
//    }
//    return _parameterValues;
//}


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

- (void)saveAsUserDefault {
    //    XLog(@"ParameterName : %@ with key %@", self.name, [self keyForCurrentParameter]);
    NSData *myEncodedObject = [NSKeyedArchiver archivedDataWithRootObject:self];
    [[SettingsStoreUserDefaults sharedStore] 
     setObject:myEncodedObject forKey:[self keyForCurrentParameter]];
}

- (BOOL)isManualParameterType {
    return ([[self type] isEqualToString:kNumericParameter]
            ||
            [[self type] isEqualToString:kStringParameter]);
}

- (NSString *)executionCommandWithString:(NSString *)string {
    NSString *result;

    NSMutableArray *tmpArray = [[NSMutableArray alloc] init];

    for (OperationItemActionParameterValue *value in self.parameterValue.operationItemActionParameterValues) {
        NSString *content = value.content;
        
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
        result = [param executionCommandWithString:result];
    }
    
    if (string) {
        result = [string stringByAppendingFormat:@" %@", result];
    }
    
    return result;
}

- (NSString *)executionCommand {
    return [self executionCommandWithString:nil];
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


//#pragma mark -
//
//- (BOOL)isEqual:(id)object {
//    if (![object isKindOfClass:[OperationItemActionParameter class]]) {
//        return NO;
//    }
//    // TODO!!!
//    return YES;
//    
////    BOOL result = [self.type isEqualToString:val.type];
////    result &= [self.name isEqual:val.name];
////    
////    return result;
//    
//}


@end
