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
        // TODO
        // get the allowed operations information from webservice
        [self setCurrentServer:server];
        [self setMenuGroups:[self fetchMenuFromFile]];
    }
    return self;
}

- (NSMutableArray *)fetchMenuFromFile {
    NSMutableArray *menuItems = [[NSMutableArray alloc] init];

    NSString* plistPath = [[NSBundle mainBundle] pathForResource:@"OperationsMenu" ofType:@"plist"];
   // NSLog(@"Path for MenuFile: %@", plistPath);
    
    NSArray *menuDic = [NSArray arrayWithContentsOfFile:plistPath];
//    for (id obj in menuDic) {
//        NSLog(@"Content: %@", obj);
//    }
    
    // menuGroups
    for (NSDictionary *group in menuDic) {
        float groupIdentifier = [[group objectForKey:@"Identifier"] intValue];

        NSMutableArray *menuOperations = [NSMutableArray array];
        
        // Operations
        NSArray *operationsArray = [group objectForKey:@"MenuOperations"];
        
        for (NSDictionary *operation in operationsArray) {
            MenuOperation *menuOperation = [[MenuOperation alloc] 
                                            initWithIdentifier:[[operation objectForKey:@"Identifier"] intValue] 
                                            sectionIdentifier:groupIdentifier 
                                            title:[operation objectForKey:@"Title"] 
                                            sortOrder:[[operation objectForKey:@"SortOrder"] floatValue] 
                                            andViewControllerClassName:[operation objectForKey:@"ViewController"]];
            [menuOperations addObject:menuOperation];
        }

        if ([menuOperations count] > 0) {        
            MenuGroup *menuGroup = [[MenuGroup alloc] 
                                    initWithIdentifier:groupIdentifier 
                                    title:[group objectForKey:@"Title"] 
                                    sortOrder:[[group objectForKey:@"SortOrder"] floatValue] 
                                    andMenuOperations:menuOperations];
         
            [menuItems addObject:menuGroup];
        }
    }
  
    return menuItems;
}

- (NSMutableArray *)fetchDummyMenuItems {
    NSMutableArray *menuItems = [[NSMutableArray alloc] init];
    
    // TODO: use external file (XML or better plist!)
//    NSLog(@"Items for Server:%@", [[self currentServer] serverName]);
    
    // first the group
    int groupIdentifier = 1;
    MenuGroup *group1 = [[MenuGroup alloc] 
                             initWithIdentifier:groupIdentifier 
                             title:@"Hardware" 
                             sortOrder:1.0 
                             andMenuOperations:[NSMutableArray 
                                                arrayWithObjects:
                                                [[MenuOperation alloc] 
                                                 initWithIdentifier:1 
                                                 sectionIdentifier:groupIdentifier 
                                                 title:@"Drives" 
                                                 sortOrder:1.0
                                                 andViewControllerClassName:@"DriveListViewController"],
                                                
                                                [[MenuOperation alloc] 
                                                initWithIdentifier:2 
                                                sectionIdentifier:groupIdentifier 
                                                title:@"Paths" 
                                                sortOrder:2.0
                                                andViewControllerClassName:@"PathListViewController"],

                                                [[MenuOperation alloc] 
                                                 initWithIdentifier:3 
                                                 sectionIdentifier:groupIdentifier 
                                                 title:@"Datamovers" 
                                                 sortOrder:3.0
                                                 andViewControllerClassName:@"DatamoverListViewController"],
                                                nil]];
    
    [menuItems addObject:group1];
    
    // second
    groupIdentifier = 2;
    MenuGroup *group2 = [[MenuGroup alloc] 
                             initWithIdentifier:groupIdentifier 
                             title:@"Volumes and Storagepools" 
                             sortOrder:2.0 
                             andMenuOperations:[NSMutableArray 
                                                arrayWithObjects:
                                                [[MenuOperation alloc] 
                                                 initWithIdentifier:4 
                                                 sectionIdentifier:groupIdentifier 
                                                 title:@"Library Volumes" 
                                                 sortOrder:1.0
                                                 andViewControllerClassName:@"LibraryVolumeListViewController"],
                                                
                                                [[MenuOperation alloc] 
                                                 initWithIdentifier:5 
                                                 sectionIdentifier:groupIdentifier 
                                                 title:@"Storagepool Volumes" 
                                                 sortOrder:2.0
                                                 andViewControllerClassName:@"StoragePoolVolumeListViewController"],
                                                
                                                [[MenuOperation alloc] 
                                                 initWithIdentifier:6 
                                                 sectionIdentifier:groupIdentifier 
                                                 title:@"Storagepools" 
                                                 sortOrder:3.0
                                                 andViewControllerClassName:@"StoragePoolListViewController"],
                                                nil]];    
    [menuItems addObject:group2];
    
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
    
    return result;
}

@end
