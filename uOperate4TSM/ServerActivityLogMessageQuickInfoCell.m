//
//  ServerActivityQuickInfoCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerActivityLogMessageQuickInfoCell.h"
#import "UIView+Size.h"

#define MARGIN 10.0f

@interface ServerActivityLogMessageQuickInfoCell () {
    NSIndexPath *_indexPath;
    UIImageView *_deviderImageView;
}

@end

@implementation ServerActivityLogMessageQuickInfoCell

+ (CGFloat)rowHeight {
    return 119.0;
}

+ (NSString *)cellIdentifier {
    return @"ServerActivityLogMessageQuickInfoCell";
}

+ (NSString *)nibName {
    return @"ServerActivityLogMessageQuickInfoCell";
}

-(void)awakeFromNib {
    [super awakeFromNib];   

    self.backgroundView = [[UTThemeManager sharedTheme] styledCellBackgroundView];
    self.backgroundColor = [[UTThemeManager sharedTheme] backgroundColorForOperationItemCell];
    self.accessoryType = UITableViewCellAccessoryNone;

    self.headlineLabel.textColor = [[UTThemeManager sharedTheme] textColorForProcessLogHeadline];
    self.contentTextView.textColor = [[UTThemeManager sharedTheme] textColorForProcessLog];
    self.contentTextView.backgroundColor = [[UTThemeManager sharedTheme] backgroundColorForProcessLogContent];
    
    _deviderImageView = [[UIImageView alloc]initWithImage:[[UTThemeManager sharedTheme]tableDividerImage]];
    
}

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    _deviderImageView.right = self.contentView.width - MARGIN - self.statusImageView.width - MARGIN;
    _deviderImageView.height = self.height;
    
    [self.contentView addSubview:_deviderImageView];
    
    self.contentTextView.frame = CGRectMake(MARGIN,
                                            self.contentTextView.frame.origin.y,
                                            _deviderImageView .left - 2 * MARGIN,
                                            self.contentTextView.frame.size.height);

    self.headlineLabel.frame = CGRectMake(MARGIN,
                                            self.headlineLabel.frame.origin.y,
                                            _deviderImageView.left - 2 * MARGIN,
                                            self.headlineLabel.frame.size.height);
    
}

- (void)dealloc {
    self.headlineLabel = nil;
    self.contentTextView = nil;
    self.statusImageView = nil;
}
@end
