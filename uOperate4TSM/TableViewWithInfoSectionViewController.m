//
//  TableWithInfoSectionViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 25.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TableViewWithInfoSectionViewController.h"
#import "RoundedRectView.h"

#define VIEW_BACKGROUND_COLOR [UIColor colorWithRed: 208.0/255.0 green: 210.0/255.0 blue: 216.0/255.0 alpha:1.0];
#define INFO_SECTION_BACKGROUND_COLOR [UIColor colorWithRed: 224.0/255.0 green: 227.0/255.0 blue: 232.0/255.0 alpha:1.0];

@implementation TableViewWithInfoSectionViewController

@synthesize tableView = _tableView;
@synthesize sectionView = _sectionView;
@synthesize sectionInfoView = _sectionInfoView;
@synthesize sectionInfoScrollView = _sectionInfoScrollView;
@synthesize sectionInfoTitleLabel = _sectionInfoTitleLabel;
@synthesize sectionInfoContent = _sectionInfoContent;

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
    CGFloat margin = 10.0f;
    
    if (isModalInFormSheet) {
        self.view.frame = CGRectMake(0, 0, 540.0f, 620.0f);
        margin = 30.0f;
    }
    
    self.view.backgroundColor = [UIColor clearColor];
    
//    XLog(@"self.view.frame: %@ ", NSStringFromCGRect(self.view.frame));
    
    CGRect maxFrame = self.view.frame;
    // wee ned some odd calculation because we need to show the last cell half as indication for the user, that there is more data
    CGRect tableFrame = CGRectMake(0, 0, maxFrame.size.width, (maxFrame.size.height * 0.65f) - 30.0f);

//    XLog(@"tableFrame: %@ ", NSStringFromCGRect(tableFrame));
    
    self.tableView = [[UITableView alloc] initWithFrame:tableFrame style:_style];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.backgroundColor = VIEW_BACKGROUND_COLOR;
    
    [[self view] addSubview:self.tableView];
    
    CGRect sectionFrame = CGRectMake(0, tableFrame.size.height, 
                                     maxFrame.size.width,
                                     maxFrame.size.height - tableFrame.size.height - DEFAULT_NAVIGATION_BAR_HEIGHT);

//    XLog(@"sectionFrame: %@ ", NSStringFromCGRect(sectionFrame));
    
    self.sectionView = [[UIView alloc] initWithFrame:sectionFrame];
    self.sectionView.backgroundColor = VIEW_BACKGROUND_COLOR;
    [[self view] addSubview:self.sectionView];
    
    CGFloat labelSpace = 10.0;
    
    CGRect sectionTitleFrame = CGRectMake(margin + labelSpace, 
                                          labelSpace, 
                                          self.sectionView.frame.size.width - (margin * 2), 
                                          DEFAULT_LABEL_FONT_HEIGHT);
    
//    XLog(@"sectionTitleFrame: %@ ", NSStringFromCGRect(sectionTitleFrame));
    
    self.sectionInfoTitleLabel = [[UILabel alloc] initWithFrame:sectionTitleFrame];

    self.sectionInfoTitleLabel.backgroundColor = [UIColor clearColor];
    self.sectionInfoTitleLabel.textColor = TABLE_SECTION_HEADER_TEXT_COLOR;
    self.sectionInfoTitleLabel.font = [UIFont boldSystemFontOfSize: 17];
    self.sectionInfoTitleLabel.shadowColor = [UIColor whiteColor];
    self.sectionInfoTitleLabel.shadowOffset = CGSizeMake(0.0, 1.0);

    [self.sectionView addSubview:self.sectionInfoTitleLabel];
    
    CGRect infoViewFrame = CGRectMake(margin, 
                                      self.sectionInfoTitleLabel.frame.origin.y
                                      + self.sectionInfoTitleLabel.frame.size.height 
                                      + labelSpace, 
                                      self.sectionView.frame.size.width - (margin * 2), 
                                      
                                      self.sectionView.frame.size.height 
                                      - self.sectionInfoTitleLabel.frame.origin.y
                                      - self.sectionInfoTitleLabel.frame.size.height 
                                      - labelSpace
                                      - margin);
    
//    XLog(@"infoViewFrame: %@ ", NSStringFromCGRect(infoViewFrame));
    
    self.sectionInfoView = [[RoundedRectView alloc] initWithFrame:infoViewFrame];
    self.sectionInfoView.backgroundColor = INFO_SECTION_BACKGROUND_COLOR;
    [self.sectionView addSubview:self.sectionInfoView];

    CGFloat labelMargin = 5.0f;
    CGRect infoScrollViewFrame = CGRectMake(0, 0, 
                                            self.sectionInfoView.frame.size.width, 
                                            self.sectionInfoView.frame.size.height);

//    XLog(@"infoScrollViewFrame: %@ ", NSStringFromCGRect(infoScrollViewFrame));
    
    self.sectionInfoScrollView = [[UIScrollView alloc] initWithFrame:infoScrollViewFrame];


    [self.sectionInfoView addSubview:self.sectionInfoScrollView];
    
    CGRect infoContentLabelFrame = CGRectMake(labelMargin * 2, 
                                             labelMargin, 
                                             self.sectionInfoScrollView.frame.size.width - (labelMargin * 4),
                                             self.sectionInfoScrollView.frame.size.height);
    
//    XLog(@"infoContenLabelFrame: %@ ", NSStringFromCGRect(infoContentLabelFrame));
    
    _infoContentLabel = [[UILabel alloc] initWithFrame:infoContentLabelFrame];
    _infoContentLabel.textColor = [UIColor grayColor];
    _infoContentLabel.font = [UIFont systemFontOfSize:14.0];
    
    _infoContentLabel.backgroundColor = [UIColor clearColor];
    _infoContentLabel.numberOfLines = 0; //will wrap text in new line
    _infoContentLabel.lineBreakMode = UILineBreakModeWordWrap;
    
    [self.sectionInfoScrollView addSubview:_infoContentLabel];
}

- (void)setSectionInfoContent:(NSString *)infoContent {
    _sectionInfoContent = infoContent;
    _infoContentLabel.text = _sectionInfoContent;
    CGRect oldFrame = _infoContentLabel.frame;
    [_infoContentLabel sizeToFit];

    // we need to adjust the label height again, because we get sometimes two lines, where only one is needet
    if (_infoContentLabel.frame.size.width < oldFrame.size.width) {
        _infoContentLabel.frame = CGRectMake(_infoContentLabel.frame.origin.x, 
                                             _infoContentLabel.frame.origin.y, 
                                             oldFrame.size.width, 
                                             _infoContentLabel.frame.size.height);
    }
    
    self.sectionInfoScrollView.contentSize = CGSizeMake(self.sectionInfoScrollView.frame.size.width,
                                                        _infoContentLabel.frame.size.height + 10.0f);
}

#pragma mark - UITableViewDataSource
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    return nil;
}


@end
