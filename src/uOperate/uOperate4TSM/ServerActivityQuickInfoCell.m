//
//  ServerActivityQuickInfoCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerActivityQuickInfoCell.h"
#import "UIView+Size.h"

#define MARGIN 10.0f

@interface ServerActivityQuickInfoCell () {
    NSIndexPath *_indexPath;
    UIImageView *_deviderImageView;
}

@end

@implementation ServerActivityQuickInfoCell

+ (CGFloat)rowHeight {
    return 119.0;
}

+ (NSString *)cellIdentifier {
    return @"ServerActivityQuickInfoCell";
}

+ (NSString *)nibName {
    return @"ServerActivityQuickInfoCell";
}

-(void)awakeFromNib {
    [super awakeFromNib];   

    self.backgroundView = [[UTThemeManager sharedTheme] styledCellBackgroundView];
    self.backgroundColor = [[UTThemeManager sharedTheme] backgroundColorForOperationItemCell];
    self.accessoryType = UITableViewCellAccessoryNone;

    self.headlineLabel.textColor = [[UTThemeManager sharedTheme] textColorForProcessLogHeadline];
    self.contentTextView.textColor = [[UTThemeManager sharedTheme] textColorForProcessLog];
    self.contentTextView.backgroundColor = [[UTThemeManager sharedTheme] backgroundColorForProcessLogContent];
    
    [[UTThemeManager sharedTheme]setColorsForButtonStates:self.cancelButton];
    [[UTThemeManager sharedTheme]setColorsForButtonStates:self.replyButton];
    [[UTThemeManager sharedTheme]setColorsForButtonStates:self.followButton];
    
    [self.replyButton setTitle:[Common
        localizedStringWithLocalisationPrefix:@"ServerActivityQuickInfoCell.replyButton.titleLabel.text"]
                      forState:UIControlStateNormal];
    [self.cancelButton setTitle:[Common localizedStringWithLocalisationPrefix:@"ServerActivityQuickInfoCell.cancelButton.titleLabel.text"]
                       forState:UIControlStateNormal];
    [self.followButton setTitle:[Common localizedStringWithLocalisationPrefix:@"ServerActivityQuickInfoCell.followButton.titleLabel.text"]
                       forState:UIControlStateNormal];
    
    _deviderImageView = [[UIImageView alloc]initWithImage:[[UTThemeManager sharedTheme]tableDividerImage]];
    
    [self showActivity:NO];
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
    
    self.cancelButton.right = _deviderImageView.left - MARGIN;
    self.replyButton.right = self.cancelButton.right;
    self.followButton.right = self.cancelButton.right;
    
    self.contentTextView.frame = CGRectMake(MARGIN,
                                            self.contentTextView.frame.origin.y,
                                            self.cancelButton.left - 2 * MARGIN,
                                            self.contentTextView.frame.size.height);

    self.headlineLabel.frame = CGRectMake(MARGIN,
                                            self.headlineLabel.frame.origin.y,
                                            _deviderImageView.left - 2 * MARGIN,
                                            self.headlineLabel.frame.size.height);
    
}

- (NSIndexPath *)indexPath {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(ServerActivityQuickInfoCellDelegate)]) {
        _indexPath  = [self.delegate indexPathForCell:self];
    }
    return _indexPath;
}

- (void)showActivity:(BOOL)show {
    self.activityIndicatorView.hidden = !show;
    if (show) {
        [self.activityIndicatorView startAnimating];
    } else {
        [self.activityIndicatorView stopAnimating];
    }
}

- (IBAction)cancel:(id)sender {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(ServerActivityQuickInfoCellDelegate)]) {
        [self.delegate cancel:self forCellAtIndexPath:[self indexPath]];
    }
}

- (IBAction)reply:(id)sender {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(ServerActivityQuickInfoCellDelegate)]) {
        [self.delegate reply:self forCellAtIndexPath:[self indexPath]];
    }
}

- (IBAction)follow:(id)sender {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(ServerActivityQuickInfoCellDelegate)]) {
        [self.delegate follow:self forCellAtIndexPath:[self indexPath]];
    }
}

- (void)setAccessibilityLabel:(NSString *)accessibilityLabel {
    [super setAccessibilityLabel:accessibilityLabel];
    self.cancelButton.accessibilityLabel = [NSString stringWithFormat:@"Cancel process %@", accessibilityLabel];
    self.replyButton.accessibilityLabel = [NSString stringWithFormat:@"Reply process %@", accessibilityLabel];
    self.followButton.accessibilityLabel = [NSString stringWithFormat:@"Follow process %@", accessibilityLabel];
}

- (void)dealloc {
    [self.activityIndicatorView stopAnimating];
    self.headlineLabel = nil;
    self.contentTextView = nil;
    self.activityIndicatorView = nil;
    self.replyButton = nil;
    self.cancelButton = nil;
    self.followButton = nil;
    self.statusImageView = nil;
    self.delegate = nil;
}
@end
