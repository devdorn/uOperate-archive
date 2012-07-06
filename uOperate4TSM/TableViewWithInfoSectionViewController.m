//
//  TableWithInfoSectionViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 25.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TableViewWithInfoSectionViewController.h"
#import "RoundedRectView.h"

@implementation TableViewWithInfoSectionViewController

@synthesize tableView = _tableView;

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super init];
    if (self) {
        _style = style;
    }
    return self;
}

- (void)loadView {
    [super loadView];
   
    self.tableView = [[UITableView alloc] initWithFrame:self.contentView.frame style:_style];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    
    [[self contentView] addSubview:self.tableView];
}

#pragma mark - UITableViewDataSource
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    return nil;
}


@end
