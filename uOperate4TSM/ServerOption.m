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
#import "SoftwareVersionRange.h"

@implementation ServerOption

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeServerOption;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"optionName" andLabel:@"Name"], nil];

    return result;
}


+ (NSDictionary *)validServerOptions {
    NSDictionary *result = [[NSDictionary alloc] initWithObjectsAndKeys:
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.3"],@"ADMINCOMMTIMEOUT",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.3"],@"ADMINIDLETIMEOUT",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"5.5" andMaxVersion:@"5.5"],@"BUFPOOLSIZE",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.3"],@"CHECKTAPEPOS",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.2"],@"CLIENTDEDUPTXNLIMIT",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.1"],@"COMMTIMEOUT",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.3"],@"DEDUPTIER2FILESIZE",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.3"],@"DEDUPTIER3FILESIZE",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.1"],@"DEDUPREQUIRESBACKUP",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.1"],@"DNSLOOKUP",
                            [[SoftwareVersionRange alloc] init],@"EXPINTERVAL",
                            [[SoftwareVersionRange alloc] init],@"EXPQUIET",
                            [[SoftwareVersionRange alloc] init],@"IDLETIMEOUT",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"5.5" andMaxVersion:@"5.5"],@"LOGWARNFULLPERCENT ",
                            [[SoftwareVersionRange alloc] init],@"MAXSESSIONS",
                            [[SoftwareVersionRange alloc] init],@"MOVEBATCHSIZE",
                            [[SoftwareVersionRange alloc] init],@"MOVESIZETHRESH",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.1"],@"NDMPPREFDATAINTERFACE",
                            [[SoftwareVersionRange alloc] init],@"NUMBERFORMAT",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.1"],@"RECLAIMDELAY",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.1"],@"RECLAIMPERIOD",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.3"],@"RESOURCETIMEOUT",
                            [[SoftwareVersionRange alloc] init],@"RESTOREINTERVAL",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.1"],@"RETENTIONEXTENSION",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.1"],@"SANDISCOVERY",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.1"],@"SANREFRESHTIME",
                            [[SoftwareVersionRange alloc] initWithMinVersion:@"6.2"],@"SERVERDEDUPTXNLIMIT",
                            [[SoftwareVersionRange alloc] init],@"SHREDDING",
                            [[SoftwareVersionRange alloc] init],@"THROUGHPUTDATATHRESHOLD",
                            [[SoftwareVersionRange alloc] init],@"THROUGHPUTTIMETHRESHOLD",
                            [[SoftwareVersionRange alloc] init],@"TXNGROUPMAX",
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
    SoftwareVersionRange *optionVersion = [[ServerOption validServerOptions] objectForKey:key];
    if (optionVersion && [SoftwareVersionRange isVersion:version inSoftwareVersionRange:optionVersion]) {
        // only enabled actions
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
