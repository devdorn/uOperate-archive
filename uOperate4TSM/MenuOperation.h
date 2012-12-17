//
//  Operation.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@class MenuSection;

@interface MenuOperation : NSObject

@property (nonatomic) int identifier;
@property (nonatomic) int groupIdentifier;
@property (nonatomic, copy) NSString *title;
@property (nonatomic) float sortOrder;
@property (nonatomic, copy) NSString *viewControllerClassName;

- (id)initWithIdentifier:(int)identifier
       groupIdentifier:(int)groupIdentifier
                   title:(NSString *)operationTitle 
               sortOrder:(float)order
andViewControllerClassName:(NSString *) className;

@end
