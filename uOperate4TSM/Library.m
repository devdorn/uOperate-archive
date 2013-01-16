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
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionsReader.h"
#import "OperationItemActionParameterValue.h"

@implementation Library

- (OperationItemType)operationItemType {
    return [Library operationItemTypeForClass];
}

- (void)setLibraryName:(NSString *)libraryName {
    _libraryName = libraryName;
    self.title = libraryName;
    self.contextString = [Common stringWithSpacesQuoted:libraryName];
}

- (NSString *)title {
    return [self libraryName];
}

- (void)setTitel:(NSString *)titel {
    [self setLibraryName:titel];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Library Name" andValue:self.libraryName],
                              [[KeyLabelValue alloc]initWithLabel:@"Library Type" andValue:self.libraryType],
                              [[KeyLabelValue alloc]initWithLabel:@"ACS Id" andValue:[NSNumber numberWithInt:self.acsId]],
                              [[KeyLabelValue alloc]initWithLabel:@"Private Category" andValue:[NSNumber numberWithInt:self.privateCategory]],
                              [[KeyLabelValue alloc]initWithLabel:@"Scratch Category" andValue:[NSNumber numberWithInt:self.scratchCategory]],
                              [[KeyLabelValue alloc]initWithLabel:@"WORM Scratch Category" andValue:[NSNumber numberWithInt:self.wormScratchCat]],
                              [[KeyLabelValue alloc]initWithLabel:@"External Manager" andValue:self.externalMgr],
                              [[KeyLabelValue alloc]initWithLabel:@"Shared" andValue:[Common stringFromYesNoType:self.shared]],
                              [[KeyLabelValue alloc]initWithLabel:@"LanFree" andValue:[Common stringFromYesNoType:self.lanFree]],
                              [[KeyLabelValue alloc]initWithLabel:@"ObeyMountRetention" andValue:[Common stringFromYesNoType:self.obeyMountRetention]],
                              [[KeyLabelValue alloc]initWithLabel:@"Primary Library Manager" andValue:self.primaryLibMgr],
                              [[KeyLabelValue alloc]initWithLabel:@"WWN" andValue:self.WWNNumber],
                              [[KeyLabelValue alloc]initWithLabel:@"Serial Number" andValue:self.librarySerial],
                              [[KeyLabelValue alloc]initWithLabel:@"AutoLabel" andValue:self.autolabel],
                              [[KeyLabelValue alloc]initWithLabel:@"Reset Drives" andValue:[Common stringFromYesNoType:self.resetDrives]],
                              [[KeyLabelValue alloc]initWithLabel:@"Relabel Scratch" andValue:[Common stringFromYesNoType:self.relabelScratch]],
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

    // ignore baseDisciptor in current sort request
    if (key != @"libraryName") {
        [result addObject:currentDescriptor];
    }
    
    [result addObject:baseDescriptor1];

    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems 
                                        andVersion:(NSString *)version {
//    XLog();  
    if (!([operationItems count] > 0)) {
        return nil;
    }
    
    // libray Actions can only be performed on one library at the time
    Library *currentItem = (Library *) [operationItems objectAtIndex:0];
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:OperationItemTypeLibrary
                                          andOperationItems:operationItems];
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    // check item dependent actions
    OperationItemAction *auditLibraryAction = [OperationItemActionsReader operationItemActionForName:@"AUDIT LIBrary"
                                                                                             inArray:result];

    OperationItemAction *checkinLibVolAction = [OperationItemActionsReader operationItemActionForName:@"CHECKIn LIBVolume"
                                                                                              inArray:result];
    
    OperationItemAction *checkOutLibVolAction = [OperationItemActionsReader operationItemActionForName:@"CHECKOut LIBVolume"
                                                                                               inArray:result];

    OperationItemAction *labelLibVolAction = [OperationItemActionsReader operationItemActionForName:@"LABEL LIBVolume"
                                                                                            inArray:result];

   
    // library Typ SCSI, 349X oder ACSLS.
    // -    Es existieren keine aktiven Prozesse für die ausgewählte Library und es ist kein - der Library zugeordnetes - Laufwerk in Benutzung.
    // -    Es steht mindestens ein - der Library zugeordnetes - Laufwerk zur Verfügung.
    
    if (!([Common string:currentItem.libraryType isEqualToString:@"SCSI"]
        || [Common string:currentItem.libraryType isEqualToString:@"349X"]
        || [Common string:currentItem.libraryType isEqualToString:@"ACSLS"])) {

        // NO Audit for types other than these
        [OperationItemActionsReader hideOperationItemActions:result withValues:
                        [NSArray arrayWithObjects:auditLibraryAction.name,
                                                  checkinLibVolAction.name,
                                                  checkOutLibVolAction.name,
                                                  nil] forKey:@"name"];
        
        if (![Common string:currentItem.libraryType isEqualToString:@"MANUAL"]) {
            labelLibVolAction.hidden = YES;
        }
    }

    // Handle parameter
    
    OperationItemActionParameter *param;
    
    // only library of type SCSI
    if (![Common string:currentItem.libraryType isEqualToString:@"SCSI"]) {
        param = [checkinLibVolAction operationItemActionParameterForName:@"STATus"];
        [param operationItemActionValueWithContent:@"CLEaner" isVisible:NO];
        
        param = [checkinLibVolAction operationItemActionParameterForName:@"CHECKLabel"];
        [param operationItemActionValueWithContent:@"Barcode" isVisible:NO];
        
        param = [checkinLibVolAction operationItemActionParameterForName:@"CLEanings"];
        param.hidden = YES;
        
        
        param = [checkOutLibVolAction operationItemActionParameterForName:@"CHECKLabel"];
        param.hidden = YES;
        
        param = [checkOutLibVolAction operationItemActionParameterForName:@"FORCE"];
        param.hidden = YES;

        // special control whith parameter LABELSource as possible Value.
        param = [labelLibVolAction operationItemActionParameterForName:@"SEARCH"];
        for (OperationItemActionParameterValue *possibleValue in param.visiblePossibleValues) {
            if ([possibleValue.content isKindOfClass:[OperationItemActionParameter class]]) {
                OperationItemActionParameter *subParam = (OperationItemActionParameter *)possibleValue.content;
                if ([Common string:subParam.name isEqualToString:@"LABELSource"]) {
                    possibleValue.hidden = YES;
                    break;
                }
            }
        }
    }
    
    // only library of type 349X
    if (![Common string:currentItem.libraryType isEqualToString:@"349X"]) {
        param = [checkinLibVolAction operationItemActionParameterForName:@"DEVType"];
        param.hidden = YES;
    }
    
    // only library of type ACSLS
    if (![Common string:currentItem.libraryType isEqualToString:@"ACSLS"]) {
        param = [checkOutLibVolAction operationItemActionParameterForName:@"CAP"];
        param.hidden = YES;
    }
    
    // not(!) for library of type MANUAL
    if ([Common string:currentItem.libraryType isEqualToString:@"MANUAL"]) {
        param = [labelLibVolAction operationItemActionParameterForName:@"SEARCH"];
        param.hidden = YES;
        param = [labelLibVolAction operationItemActionParameterForName:@"CHECKIN"];
        param.hidden = YES;
    }
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"isHidden == NO"]];
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeLibrary;
}

- (NSString *)description {
    return [NSString stringWithFormat:@""];
}

@end
