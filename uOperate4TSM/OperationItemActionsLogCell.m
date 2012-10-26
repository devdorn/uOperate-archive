//
//  OperationItemActionsLogCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionsLogCell.h"
#import "UIView+Size.h"

#define MARGIN 10.0f

@interface OperationItemActionsLogCell () {
    NSIndexPath *_indexPath;
    UIImageView *_deviderImageView;
}
@end

@implementation OperationItemActionsLogCell

-(void)awakeFromNib {
    [super awakeFromNib];   
    // Only Libraries use reply
    self.replyButton.hidden = YES;
    self.replyButton.titleLabel.text = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionsLogCell.replyButton.titleLabel.text"];
    self.cancelButton.titleLabel.text = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionsLogCell.cancelButton.titleLabel.text"];
    
    self.backgroundView = [[UTThemeManager sharedTheme] styledCellBackgroundView];
    self.backgroundColor = [[UTThemeManager sharedTheme] backgroundColorForOperationItemCell];
    self.accessoryType = UITableViewCellAccessoryNone;
    
    self.headlineLabel.textColor = [[UTThemeManager sharedTheme] textColorForProcessLogHeadline];
    self.contentTextView.textColor = [[UTThemeManager sharedTheme] textColorForProcessLog];
    self.contentTextView.backgroundColor = [[UTThemeManager sharedTheme] backgroundColorForProcessLogContent];
    
    [[UTThemeManager sharedTheme]setColorsForButtonStates:self.cancelButton];
    [[UTThemeManager sharedTheme]setColorsForButtonStates:self.replyButton];
    
    [self.cancelButton setTitle:[Common localizedString:@"Cancel" withLocalisationPrefix:@"OperationItemActionsLogCell"] forState:UIControlStateNormal];
    
    [self.replyButton setTitle:[Common localizedString:@"Reply" withLocalisationPrefix:@"OperationItemActionsLogCell"] forState:UIControlStateNormal];
    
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
    
    self.cancelButton.right = _deviderImageView.left - MARGIN;
    self.replyButton.right = self.cancelButton.right;
    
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
    if (!_indexPath) {
        if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemActionsLogCellDelegate)]) {
            _indexPath  = [self.delegate indexPathForCell:self];
        }
    }
    return _indexPath;
}

- (IBAction)cancel:(id)sender {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemActionsLogCellDelegate)]) {
        [self.delegate cancelProcess:self forCellAtIndexPath:[self indexPath]];
    }
}

- (IBAction)reply:(id)sender {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemActionsLogCellDelegate)]) {
        [self.delegate replyProcess:self forCellAtIndexPath:[self indexPath]];
    }
}

- (void)dealloc {
    [self.activityIndicatorView stopAnimating];
    self.headlineLabel = nil;
    self.contentTextView = nil;
    self.activityIndicatorView = nil;
    self.replyButton = nil;
    self.cancelButton = nil;
    self.statusImageView = nil;

    self.delegate = nil;
}
@end
