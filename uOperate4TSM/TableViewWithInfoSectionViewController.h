//
//  TableWithInfoSectionViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 25.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseViewController.h"

@class RoundedRectView;

@interface TableViewWithInfoSectionViewController :  BaseViewController <UITableViewDataSource, UITableViewDelegate> {
    UITableViewStyle _style;
    UILabel *_infoContentLabel;
}

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIView *sectionView;
@property (nonatomic, strong) RoundedRectView *sectionInfoView;
@property (nonatomic, strong) UIScrollView *sectionInfoScrollView;
@property (nonatomic, strong) UILabel *sectionInfoTitleLabel;
@property (nonatomic, strong) NSString *sectionInfoContent;

- (id)initWithStyle:(UITableViewStyle)style;

@end
