//
//  MenuSection.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface MenuGroup : NSObject

@property (nonatomic) int identifier;
@property (nonatomic) float sortOrder;
@property (nonatomic, strong) NSString *title;
@property (nonatomic, strong) NSMutableArray *menuOperations;

- (id)initWithIdentifier:(int)identifier 
                   title:(NSString *)groupTitle 
               sortOrder:(float)order 
       andMenuOperations:(NSArray *)operations;

@end
