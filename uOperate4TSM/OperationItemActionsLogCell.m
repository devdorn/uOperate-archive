//
//  OperationItemActionsLogCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionsLogCell.h"
#import <QuartzCore/QuartzCore.h>

@implementation OperationItemActionsLogCell

-(void)awakeFromNib {
    [super awakeFromNib];   
    [self.activityIndicatorView stopAnimating];
    // Only Libraries use reply
    self.replyButton.hidden = YES;
    self.replyButton.titleLabel.text = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionsLogCell.replyButton.titleLabel.text"];
    self.cancelButton.titleLabel.text = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionsLogCell.cancelButton.titleLabel.text"];
    
    UIEdgeInsets insets = UIEdgeInsetsMake(2.0f, 0.0f, 2.0f, 0.0f);
    UIImage *bgImage =  [[UIImage imageNamed:@"cell_bg_10x10"] resizableImageWithCapInsets:insets];
    UIImageView *imageView = [[UIImageView alloc]initWithImage:bgImage];
    
    self.backgroundView = imageView;
    self.backgroundColor = [[UTThemeManager sharedTheme] cellBackgroundColor];
}

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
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
