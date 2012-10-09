//
//  ViewWithInfoSectionViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ViewWithInfoSectionViewController.h"

@implementation ViewWithInfoSectionViewController

- (void)loadView {
    [super loadView];
    BOOL isModalInFormSheet = self.navigationController.modalPresentationStyle == UIModalPresentationFormSheet;
    CGFloat margin = 10.0f;
    
    if (isModalInFormSheet) {
        self.view.frame = CGRectMake(0, 0, 540.0f, 620.0f);
        margin = 30.0f;
    }
    
//    self.view.backgroundColor = [UIColor redColor];
    UIImageView *backgroundView =  [[UTThemeManager sharedTheme]contentBackgroundView];
    [self.view addSubview:backgroundView ];
    [self.view sendSubviewToBack:backgroundView ];

    //    XLog(@"self.view.frame: %@ ", NSStringFromCGRect(self.view.frame));
    
    CGRect maxFrame = self.view.frame;
    CGRect contentFrame = CGRectMake(0, 0, maxFrame.size.width, roundf(maxFrame.size.height * 0.70f));
    
    //    XLog(@"tableFrame: %@ ", NSStringFromCGRect(tableFrame));
    
    self.contentView = [[UIScrollView alloc] initWithFrame:contentFrame];
    self.contentView.backgroundColor = [UIColor clearColor]; //[[UTThemeManager sharedTheme]backgroundColor];
    
    [[self view] addSubview:self.contentView];
    
    CGRect sectionFrame = CGRectMake(0, contentFrame.size.height, 
                                     maxFrame.size.width,
                                     maxFrame.size.height - contentFrame.size.height - DEFAULT_NAVIGATION_BAR_HEIGHT);
    
    //    XLog(@"sectionFrame: %@ ", NSStringFromCGRect(sectionFrame));
    
    self.sectionView = [[UIView alloc] initWithFrame:sectionFrame];
    self.sectionView.backgroundColor = [UIColor clearColor]; //[[UTThemeManager sharedTheme]backgroundColor];
    [[self view] addSubview:self.sectionView];
    
    CGFloat labelSpace = 10.0;
    
    CGRect sectionTitleFrame = CGRectMake(margin + labelSpace, 
                                          labelSpace, 
                                          self.sectionView.frame.size.width - (margin * 2), 
                                          DEFAULT_LABEL_FONT_HEIGHT);
    
    //    XLog(@"sectionTitleFrame: %@ ", NSStringFromCGRect(sectionTitleFrame));
    
    self.sectionInfoTitleLabel = [[UILabel alloc] initWithFrame:sectionTitleFrame];
    
    self.sectionInfoTitleLabel.backgroundColor = [UIColor clearColor];
    self.sectionInfoTitleLabel.textColor = [[UTThemeManager sharedTheme] tableSectionHeaderTextColor];
    self.sectionInfoTitleLabel.font = [[UTThemeManager sharedTheme]boldFontOfSize:17.0f];
    self.sectionInfoTitleLabel.shadowColor = [[UTThemeManager sharedTheme] shadowColor];
    self.sectionInfoTitleLabel.shadowOffset = [[UTThemeManager sharedTheme] shadowOffset];
    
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
    
    self.sectionInfoView = [[UIView alloc] initWithFrame:infoViewFrame];
    self.sectionInfoView.backgroundColor = [[UTThemeManager sharedTheme]informationSectionBackgroundColor];
    [self.sectionView addSubview:self.sectionInfoView];
    
    
    CGRect infoTextViewFrame = CGRectMake(0, 0, 
                                          self.sectionInfoView.frame.size.width, 
                                          self.sectionInfoView.frame.size.height);
    
    //    XLog(@"infoScrollViewFrame: %@ ", NSStringFromCGRect(infoTextViewFrame));
    
    self.sectionInfoTextView = [[UITextView alloc] initWithFrame:infoTextViewFrame];
    [self.sectionInfoView addSubview:self.sectionInfoTextView];
    self.sectionInfoTextView.textColor = [[UTThemeManager sharedTheme]informationSectionTextColor];
    self.sectionInfoTextView.font = [[UTThemeManager sharedTheme]fontOfSize:14.0f];
    self.sectionInfoTextView.backgroundColor = [UIColor clearColor];
    self.sectionInfoTextView.editable = NO;
}

- (void)setSectionInfoContent:(NSString *)infoContent {
    self.sectionInfoTextView.text = infoContent;
}


@end
