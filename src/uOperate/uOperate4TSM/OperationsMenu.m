//
//  MainMenu.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationsMenu.h"
#import "TsmServer.h"
#import "MenuGroup.h"
#import "MenuOperation.h"
#import "Capability.h"

@implementation OperationsMenu

#pragma mark - Init
- (id)initWithServer:(TsmServer *)server andCapabilityIdentifiers:(NSMutableArray *)capabilityIdentifiers {
    self = [super init];
    if (self) {
        self.currentServer = server;
        self.capabilityIdentifiers = capabilityIdentifiers;
        self.menuGroups = [self fetchMenuFromFile];
    }
    return self;
}

- (NSMutableArray *)fetchMenuFromFile {
    NSMutableArray *menuItems = [[NSMutableArray alloc] init];

    NSString* plistPath = [[NSBundle mainBundle] pathForResource:@"OperationsMenu" ofType:@"plist"];
    
    NSArray *menuDic = [NSArray arrayWithContentsOfFile:plistPath];
    
    // menuGroups
    for (NSDictionary *group in menuDic) {
        int groupIdentifier = [[group objectForKey:@"Identifier"] intValue];
        
        if (![Common isValidOperationIdentifier:groupIdentifier forPart:CapabilityPartMenuGroup inIdentifiersList:self.capabilityIdentifiers]) {
            continue;
        }
        
        NSMutableArray *menuOperations = [NSMutableArray array];
        
        // Operations
        NSArray *operationsArray = [group objectForKey:@"MenuOperations"];
        
        for (NSDictionary *operation in operationsArray) {
            NSString *localizedTitle = [Common localizedString:
                                        [operation objectForKey:@"Title"]
                                        withLocalisationPrefix:@"OperationsMenu.Operation.title"];
            
            int operationIdentifier = [[operation objectForKey:@"Identifier"] intValue];
            
            if (![Common isValidOperationIdentifier:operationIdentifier forPart:CapabilityPartMenuItem inIdentifiersList:self.capabilityIdentifiers]) {
                continue;
            }

            MenuOperation *menuOperation = [[MenuOperation alloc] 
                                            initWithIdentifier:operationIdentifier 
                                            groupIdentifier:groupIdentifier 
                                            title:localizedTitle
                                            sortOrder:[[operation objectForKey:@"SortOrder"] floatValue] 
                                            andViewControllerClassName:[operation objectForKey:@"ViewController"]];
            [menuOperations addObject:menuOperation];
        }

        if ([menuOperations count] > 0) {
            NSString *localizedTitle = [Common localizedString:
                                        [group objectForKey:@"Title"]
                                        withLocalisationPrefix:@"OperationsMenu.Group.title"];

            MenuGroup *menuGroup = [[MenuGroup alloc]
                                    initWithIdentifier:groupIdentifier 
                                    title:localizedTitle 
                                    sortOrder:[[group objectForKey:@"SortOrder"] floatValue] 
                                    andMenuOperations:menuOperations];
         
            [menuItems addObject:menuGroup];
        }
    }
  
    return menuItems;
}

- (MenuGroup *)menuGroupForSectionIndex:(NSInteger)section {
    return [[self menuGroups] objectAtIndex:section];
}

- (MenuOperation *)menuOperationForIndexPath:(NSIndexPath *)indexPath {
    MenuGroup *menugroup = [self menuGroupForSectionIndex:indexPath.section];
    MenuOperation *menuOperation = [[menugroup menuOperations] objectAtIndex:indexPath.row];
    
    return menuOperation;
}

- (UIViewController *)viewControllerForMenuOperation:(MenuOperation *)menuOperation {
    UIViewController *result = nil;
    Class viewControllerClass = NSClassFromString([menuOperation viewControllerClassName]);
    
    result = [[viewControllerClass alloc] init];
    
    if ([result respondsToSelector:@selector(setCurrentServer:)]) {
        [result performSelector:@selector(setCurrentServer:) withObject:_currentServer];
    }
    
    return result;
}

@end
