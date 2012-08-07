//
//  BaseCustomTableCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface BaseCustomCell : UITableViewCell

@property (nonatomic, copy) NSString *type;
@property (nonatomic, copy) NSString *value;
@property (nonatomic, copy) NSString *rawValue;

+ (NSNumber *)cellHeight;

@end
