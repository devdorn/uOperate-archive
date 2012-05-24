//
//  MainMenu.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@class Server;
@class MenuOperation;
@class MenuGroup;

@interface OperationsMenu : NSObject

@property (nonatomic, strong) NSMutableArray *menuGroups;
@property (nonatomic, strong) Server *currentServer;

- (id)initWithServer:(Server *)server;
- (UIViewController *)viewControllerForMenuOperation:(MenuOperation *)menuOperation;
- (MenuGroup *)menuGroupForSectionIndex:(NSInteger)section;
- (MenuOperation *)menuOperationForIndexPath:(NSIndexPath *)indexPath;

@end
