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


@implementation OperationItemActionsLogCell

-(void)awakeFromNib {
    [super awakeFromNib];   
    [self.activityIndicatorView stopAnimating];
    // Only Libraries use reply
    self.replyButton.hidden = YES;
    self.replyButton.titleLabel.text = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionsLogCell.replyButton.titleLabel.text"];
    self.cancelButton.titleLabel.text = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionsLogCell.cancelButton.titleLabel.text"];
    
    self.backgroundView = [[UTThemeManager sharedTheme] styledCellBackgroundView];
    self.backgroundColor = [[UTThemeManager sharedTheme] cellBackgroundColor];
    
    self.headlineLabel.textColor = [[UTThemeManager sharedTheme] textColorForProcessLogHeadline];
    self.contentTextView.textColor = [[UTThemeManager sharedTheme] textColorForProcessLog];
    self.contentTextView.backgroundColor = [[UTThemeManager sharedTheme] backgroundColorForProcessLogContent];
    
    [[UTThemeManager sharedTheme]setColorsForButtonStates:self.cancelButton];
    [[UTThemeManager sharedTheme]setColorsForButtonStates:self.replyButton];
}

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
    }
    return self;
}

- (void)layoutSubviews {
    //    XLog();
    [super layoutSubviews];
    
    UIImageView *deviderImageView = [[UIImageView alloc]initWithImage:[[UTThemeManager sharedTheme]tableDividerImage]];
    deviderImageView.right = self.statusImageView.left - MARGIN;
    deviderImageView.height = self.height;
    
    [self.contentView addSubview:deviderImageView];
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
    self.delegate = nil;
}
@end
