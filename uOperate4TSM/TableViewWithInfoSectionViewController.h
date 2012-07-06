//
//  TableWithInfoSectionViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 25.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ViewWithInfoSectionViewController.h"

@class RoundedRectView;

@interface TableViewWithInfoSectionViewController :  ViewWithInfoSectionViewController <UITableViewDataSource, UITableViewDelegate> {
    UITableViewStyle _style;
}

@property (nonatomic, strong) UITableView *tableView;
- (id)initWithStyle:(UITableViewStyle)style;
@end