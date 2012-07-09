//
//  ViewWithInfoSectionViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseViewController.h"

@class RoundedRectView;

@interface ViewWithInfoSectionViewController : BaseViewController

@property (nonatomic, strong) UIScrollView *contentView;
@property (nonatomic, strong) UIView *sectionView;
@property (nonatomic, strong) RoundedRectView *sectionInfoView;
@property (nonatomic, strong) UILabel *sectionInfoTitleLabel;
@property (nonatomic, strong) UITextView *sectionInfoTextView;

- (void)setSectionInfoContent:(NSString *)infoContent;

@end
