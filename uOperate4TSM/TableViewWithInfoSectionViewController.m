//
//  TableWithInfoSectionViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 25.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TableViewWithInfoSectionViewController.h"
#import "RoundedRectView.h"

#define kViewBackgroundColor [UIColor colorWithRed: 208.0/255.0 green: 210.0/255.0 blue: 216.0/255.0 alpha:1.0];

@implementation TableViewWithInfoSectionViewController

@synthesize tableView = _tableView;
@synthesize sectionView = _sectionView;
@synthesize sectionInfoView = _sectionInfoView;
@synthesize sectionInfoScrollView = _sectionInfoScrollView;
@synthesize sectionInfoTitleLabel = _sectionInfoTitleLabel;

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super init];
    if (self) {
        _style = style;
    }
    return self;
}

- (void)loadView {
    [super loadView];
    BOOL isModalInFormSheet = self.navigationController.modalPresentationStyle == UIModalPresentationFormSheet;
    
    if (isModalInFormSheet) {
        self.view.frame = CGRectMake(0, 0, 540.0, 620.0);
    }
    
    self.view.backgroundColor = [UIColor redColor];
    
//    XLog(@"self.view.frame: %@ ", NSStringFromCGRect(self.view.frame));
    
    CGRect maxFrame = self.view.frame;
    CGRect tableFrame = CGRectMake(0, 0, maxFrame.size.width, maxFrame.size.height * 0.65);
    
    self.tableView = [[UITableView alloc] initWithFrame:tableFrame style:_style];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    [[self view] addSubview:self.tableView];
    
    CGRect sectionFrame = CGRectMake(0, tableFrame.size.height, 
                                     maxFrame.size.width, 
                                     maxFrame.size.height - tableFrame.size.height);

    self.sectionView = [[UIView alloc] initWithFrame:sectionFrame];
    self.sectionView.backgroundColor = kViewBackgroundColor;
    [[self view] addSubview:self.sectionView];
    
    
    CGFloat margin = 10.0f;
    
    if (isModalInFormSheet) {
        margin = 30.0f;
    }
    
    self.sectionInfoTitleLabel = [[UILabel alloc] initWithFrame:CGRectMake(margin, 
                                                                    0, 
                                                                    self.sectionView.frame.size.width - (margin * 2), 
                                                                    22.0)];
    
    self.sectionInfoTitleLabel.backgroundColor = [UIColor clearColor];
    self.sectionInfoTitleLabel.textColor = [UIColor colorWithRed: 59.0/255.0 
                                                    green: 67.0/255.0 
                                                     blue: 89.0/255.0 
                                                    alpha:1.0];
    self.sectionInfoTitleLabel.font = [UIFont boldSystemFontOfSize: 17];
    self.sectionInfoTitleLabel.shadowColor = [UIColor whiteColor];
    self.sectionInfoTitleLabel.shadowOffset = CGSizeMake(0.0, 1.0);

    [self.sectionView addSubview:self.sectionInfoTitleLabel];
    
    
    CGFloat labelSpace = 5.0;
    CGRect infoViewFrame = CGRectMake(margin, 
                                      self.sectionInfoTitleLabel.frame.size.height + labelSpace, 
                                      self.sectionView.frame.size.width - (margin * 2), 
                                      self.sectionView.frame.size.height - 
                                      self.sectionInfoTitleLabel.frame.size.height - 60.0);
    
//    XLog(@"infoFramSize: %@ sectionFrameSize: %@", NSStringFromCGRect(infoViewFrame), NSStringFromCGRect(self.sectionView.frame));
    
    self.sectionInfoView = [[RoundedRectView alloc] initWithFrame:infoViewFrame];
    self.sectionInfoView.backgroundColor = kViewBackgroundColor;
    [self.sectionView addSubview:self.sectionInfoView];
    
}

#pragma mark - UITableViewDataSource
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    return nil;
}


@end
