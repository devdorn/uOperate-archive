//
//  Library.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Library.h"
#import "KeyLabelValue.h"

#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
//#import "OperationItemActionParameterValue.h"

#import "OperationItemActionsReader.h"

// TEST
#import "OperationsStore.h"
#import "Server.h"

@implementation Library

@synthesize acsId = _acsId;
@synthesize autolabel = _autolabel;
@synthesize externalMgr = _externalMgr;
@synthesize lanFree = _lanFree;
@synthesize lastUpdate = _lastUpdate;
@synthesize lastUpdateBy = _lastUpdateBy;
@synthesize libraryName = _libraryName;
@synthesize librarySerial = _librarySerial;
@synthesize libraryType = _libraryType;
@synthesize obeyMountRetention = _obeyMountRetention;
@synthesize primaryLibMgr = _primaryLibMgr;
@synthesize privateCategory = _privateCategory;
@synthesize relabelScratch = _relabelScratch;
@synthesize scratchCategory = _scratchCategory;
@synthesize shared = _shared;
@synthesize wormscratchCat = _wormscratchCat;
@synthesize WWNNumber = _WWNNumber;

- (OperationItemType)operationItemType {
    return OperationItemTypeLibrary;
}

- (NSString *)title {
    return [self libraryName];
}

- (void)setTitel:(NSString *)titel {
    [self setLibraryName:titel];
}

- (NSArray *)lableValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Library Name" andValue:self.libraryName],
                              [[KeyLabelValue alloc]initWithLabel:@"Library Type" andValue:self.libraryType],
                              [[KeyLabelValue alloc]initWithLabel:@"ACS Id" andValue:[NSNumber numberWithInt:self.acsId]],
                              [[KeyLabelValue alloc]initWithLabel:@"Private Category" andValue:[NSNumber numberWithInt:self.privateCategory]],
                              [[KeyLabelValue alloc]initWithLabel:@"Scratch Category" andValue:[NSNumber numberWithInt:self.scratchCategory]],
                              [[KeyLabelValue alloc]initWithLabel:@"WORM Scratch Category" andValue:[NSNumber numberWithInt:self.wormscratchCat]],
                              [[KeyLabelValue alloc]initWithLabel:@"External Manager" andValue:self.externalMgr],
                              [[KeyLabelValue alloc]initWithLabel:@"Shared" andValue:[Common localizedBoolean:self.isShared]],
                              [[KeyLabelValue alloc]initWithLabel:@"LanFree" andValue:[Common localizedBoolean:self.isLanFree]],
                              [[KeyLabelValue alloc]initWithLabel:@"ObeyMountRetention" andValue:[Common localizedBoolean:self.isObeyMountRetention]],
                              [[KeyLabelValue alloc]initWithLabel:@"Primary Library Manager" andValue:self.primaryLibMgr],
                              [[KeyLabelValue alloc]initWithLabel:@"WWN" andValue:self.WWNNumber],
                              [[KeyLabelValue alloc]initWithLabel:@"Serial Number" andValue:self.librarySerial],
                              [[KeyLabelValue alloc]initWithLabel:@"AutoLabel" andValue:self.autolabel],
                              [[KeyLabelValue alloc]initWithLabel:@"Relabel Scratch" andValue:[Common localizedBoolean:self.isRelabelScratch]],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],                                                            
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              nil];    

    return result;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"libraryName" andLabel:@"Library Name"],
                              [[KeyLabelValue alloc] initWithKey:@"libraryType" andLabel:@"Library Typ"],
                              [[KeyLabelValue alloc] initWithKey:@"primaryLibMgr" andLabel:@"Primary Mgr."],
                              [[KeyLabelValue alloc] initWithKey:@"externalMgr" andLabel:@"External Mgr."],
                              [[KeyLabelValue alloc] initWithKey:@"librarySerial" andLabel:@"Library Serial"],
                              nil];
    
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"libraryName"
                                                                    ascending:sortAscending];
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];

    // ignore basDisciptor in current sort request
    if (key != @"libraryName") {
        [result addObject:currentDescriptor];
    }
    
    [result addObject:baseDescriptor1];

    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems 
                                        andVersion:(NSNumber *)version {
    XLog();  
    
    XLog(@"Server Version: %f", [version floatValue]);

    // libray Actions can only performed on one library at the time
    Library *currentItem = (Library *) [operationItems objectAtIndex:0];
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:OperationItemTypeLibrary
                                          andOperationItems:operationItems];
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // check item dependent actions
    if (!([Common string:currentItem.libraryType isEqualToString:@"SCSI"]
        || [Common string:currentItem.libraryType isEqualToString:@"349X"]
        || [Common string:currentItem.libraryType isEqualToString:@"ACSLS"])) {

        // NO Audit for these types
        [OperationItemActionsReader disableOperationItemActions:result withValues:[NSArray arrayWithObject:@"AUDIT LIBrary"] forKey:@"name"];
    }
    
    // check, if we have actions with dynamic content
    NSArray *typeArray = [OperationItemActionsReader operationItemActionsForOperationItemActionParameters:result withParameterType:kDynamicParameterList];
    
    XLog(@"typeArray kDynamicParameterList count = %d", [typeArray count]);
    
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isDisabled == NO"]];
    return result;
    
//    NSMutableArray *result = [NSMutableArray array];
//    
//    
//    OperationItemAction *action;
//    
//    // TBD: Get possible actions, parameter and values from plist. 
//    // Only runtime validation / checks at this point
//    
//    // Audit
//    if ([Common string:currentItem.libraryType isEqualToString:@"SCSI"]
//        || [Common string:currentItem.libraryType isEqualToString:@"349X"]
//        || [Common string:currentItem.libraryType isEqualToString:@"ACSLS"]) {
//        
//        // Dummy
//        SoftwareVersionRange versionRange = makeSoftwareVersionRange(5,7);
//        
//        // Action
//        action = [[OperationItemAction alloc] initWithName:@"AUDIT LIBrary" title:@"audit library" andIdentifier:123];
//        [[action operationItems] addObject:currentItem];
//        [result addObject:action];
//        
//        OperationItemActionParameterGroup *parameterGroup;
//        NSMutableArray *parameters = [[NSMutableArray alloc] init];
//        
//        // Parameters
//        OperationItemActionParameter *parameter;
//        NSString *parameterType = kStaticParameterList;
//        
//        parameter = [[OperationItemActionParameter alloc] initWithType:parameterType andVersionRange:versionRange];
//        [parameter setName:@"CHECKLabel"];
//
//        // Values
//        OperationItemActionParameterValue *value;
//
//        NSMutableArray *possibleValues = [[NSMutableArray alloc] initWithObjects:
//                                [[OperationItemActionParameterValue alloc] 
//                                 initWithType:parameterType value:@"Yes" andVersionRange:versionRange], 
//                                  [[OperationItemActionParameterValue alloc] 
//                                   initWithType:parameterType value:@"Barcode" andVersionRange:versionRange], 
//                                  nil];
//        [parameter setPossibleValues:possibleValues];
//        
//        value = [possibleValues objectAtIndex:0];
//        [parameter setParameterValue:value];
//        
//        [parameters addObject:parameter];
//
//        /// TEST Required
//        // Parameters
//        parameterType = kStaticParameterList;
//        
//        parameter = [[OperationItemActionParameter alloc] initWithType:parameterType andVersionRange:versionRange];
//        [parameter setName:@"STATus"];
//        [parameter setRequired:YES];
//        
//        
//        // Values
//        possibleValues = [[NSMutableArray alloc] initWithObjects:
//                                      [[OperationItemActionParameterValue alloc] 
//                                           initWithType:parameterType value:@"PRIvate" andVersionRange:versionRange], 
//                                      [[OperationItemActionParameterValue alloc] 
//                                       initWithType:parameterType value:@"SCRatch" andVersionRange:versionRange], 
//                                      [[OperationItemActionParameterValue alloc] 
//                                       initWithType:parameterType value:@"CLEaner" andVersionRange:versionRange], 
//
//                                      nil];
//        [parameter setPossibleValues:possibleValues];
//        
//        value = [possibleValues objectAtIndex:0];
//        [value setDefaultValue:YES];
//        [parameter setParameterValue:value];
//
//        [parameters addObject:parameter];
//        
//        
//        ///// TEST Numeric Value
//        // Parameters
//        parameterType = kNumericParameter;
//        
//        parameter = [[OperationItemActionParameter alloc] initWithType:parameterType 
//                                                       andVersionRange:versionRange];
//        [parameter setName:@"MAXProcess"];
//        [parameter setDescription:@"Range 1-400.\nDon't be silly!"];
////        [parameter setRequired:YES];
//        
//        // Values
//        value =  [[OperationItemActionParameterValue alloc] initWithType:parameterType 
//                                                                   value:[NSNumber numberWithInt:321] 
//                                                         andVersionRange:versionRange], 
//        [parameter setParameterValue:value];
//        [parameters addObject:parameter];
//        
//        parameterGroup = [[OperationItemActionParameterGroup alloc] initWithTitle:@"Tests" 
//                                                                      description:@"some explanation" 
//                                                                    andParameters:parameters];
//        [[action parameterGroups] addObject:parameterGroup];
//        
//        
//        //// Test Group w/o titel
//        
//        parameterType = kNumericParameter;
//        
//        parameter = [[OperationItemActionParameter alloc] initWithType:parameterType 
//                                                       andVersionRange:versionRange];
//        [parameter setName:@"NoGroupTitleItem"];
//
//        
//        // Values
//        value =  [[OperationItemActionParameterValue alloc] initWithType:parameterType 
//                                                                   value:[NSNumber numberWithInt:150471] 
//                                                         andVersionRange:versionRange], 
//        [parameter setParameterValue:value];
//        
//        parameterGroup = [[OperationItemActionParameterGroup alloc] initWithTitle:nil 
//                                                                      description:nil 
//                                                                    andParameters:[[NSMutableArray alloc] initWithObjects:parameter, nil]];
//        
//        [[action parameterGroups] addObject:parameterGroup];
//
//        
//        ///// TEST Dynamic List //////
//        
//        action = [[OperationItemAction alloc] initWithName:@"DYN LISt" title:@"dynamic list" andIdentifier:12345];
//        [[action operationItems]addObject:currentItem];
//        [result addObject:action];
//        
//        parameterType = kDynamicParameterList;
//        
//        parameter = [[OperationItemActionParameter alloc] initWithType:parameterType andVersionRange:versionRange];
//        [parameter setName:@"SOMESERVER"];
//        [parameter setDescription:@"choose wise!"];
//        //[parameter setRequired:YES];
//
//        NSMutableArray *serverList = [[OperationsStore sharedStore] localServer];
//        
//        for (Server *server in serverList) {
//            OperationItemActionParameterValue *value = [[OperationItemActionParameterValue alloc] 
//                                                        initWithType:parameterType 
//                                                        value:[server serverName] 
//                                                        andVersionRange:versionRange];
//            [[parameter possibleValues] addObject:value];
//        }
//        parameterGroup = [[OperationItemActionParameterGroup alloc] 
//                          initWithTitle:nil 
//                          description:nil 
//                          andParameters:[[NSMutableArray alloc] initWithObjects:parameter, nil]];
//        
//        [[action parameterGroups] addObject:parameterGroup];
//    }
//    return result;
}


@end
