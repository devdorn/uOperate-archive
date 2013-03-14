//
//  ServerOption.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerOption.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterComplexValue.h"
#import "OperationItemActionParameterValue.h"

@implementation ServerOption

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeServerOption;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"optionName" andLabel:@"Name"], nil];

    return result;
}


+ (NSArray *)validServerOptions {
    NSArray *result = [[NSArray alloc] initWithObjects:
                            @"ADMINCOMMTIMEOUT",
                            @"ADMINIDLETIMEOUT",
                            @"BUFPOOLSIZE",
                            @"CHECKTAPEPOS",
                            @"CLIENTDEDUPTXNLIMIT",
                            @"COMMTIMEOUT",
                            @"DEDUPTIER2FILESIZE",
                            @"DEDUPTIER3FILESIZE",
                            @"DEDUPREQUIRESBACKUP",
                            @"DNSLOOKUP",
                            @"EXPINTERVAL",
                            @"EXPQUIET",
                            @"IDLETIMEOUT",
                            @"LOGWARNFULLPERCENT ",
                            @"MAXSESSIONS",
                            @"MOVEBATCHSIZE",
                            @"MOVESIZETHRESH",
                            @"NDMPPREFDATAINTERFACE",
                            @"NUMBERFORMAT",
                            @"RECLAIMDELAY",
                            @"RECLAIMPERIOD",
                            @"RESOURCETIMEOUT",
                            @"RESTOREINTERVAL",
                            @"RETENTIONEXTENSION",
                            @"SANDISCOVERY",
                            @"SANREFRESHTIME",
                            @"SERVERDEDUPTXNLIMIT",
                            @"SHREDDING",
                            @"THROUGHPUTDATATHRESHOLD",
                            @"THROUGHPUTTIMETHRESHOLD",
                            @"TXNGROUPMAX",
                            nil];
    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    if (operationItems.count != 1) {
        return nil;
    }

    ServerOption *currentOption = [operationItems objectAtIndex:0];
    NSString *key = [currentOption.optionName uppercaseString];
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:ServerOption.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];

    // we only have on action here!
    if ([[ServerOption validServerOptions] indexOfObject:key] != NSNotFound) {
        OperationItemAction *action = [OperationItemActionsReader operationItemActionForName:@"SETOPT"
                                                                                                  inArray:result];
        OperationItemActionParameter *parm = [action operationItemActionParameterForName:@"option_value"];
        
        parm.parameterValue.operationItemActionParameterValue = [[OperationItemActionParameterValue alloc] initWithType:parm.type content:currentOption.optionValue andOperationItemActionParameter:parm];
        
        result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    } else {
        result = nil;
    }
    
    return result;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    return self.optionName;
}

- (NSString *)title {
    return self.optionName;
}

- (OperationItemType)operationItemType {
    return [ServerOption operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    return nil;
}

@end
