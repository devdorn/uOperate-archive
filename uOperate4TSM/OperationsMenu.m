//
//  MainMenu.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationsMenu.h"
#import "Server.h"
#import "MenuGroup.h"
#import "MenuOperation.h"

@implementation OperationsMenu

@synthesize menuGroups = _menuGroups;
@synthesize currentServer = _currentServer;

#pragma mark - Init
- (id)initWithServer:(Server *)server {
    self = [super init];
    if (self) {
        // TODO: get the allowed operations information from webservice
        [self setCurrentServer:server];
        [self setMenuGroups:[self fetchMenuFromFile]];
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

        NSMutableArray *menuOperations = [NSMutableArray array];
        
        // Operations
        NSArray *operationsArray = [group objectForKey:@"MenuOperations"];
        
        for (NSDictionary *operation in operationsArray) {
            NSString *localizedTitle = [Common localizedString:
                                        [operation objectForKey:@"Title"]
                                        withLocalisationPrefix:@"OperationsMenu.Operation.title"];
            
            MenuOperation *menuOperation = [[MenuOperation alloc] 
                                            initWithIdentifier:[[operation objectForKey:@"Identifier"] intValue] 
                                            sectionIdentifier:groupIdentifier 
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
