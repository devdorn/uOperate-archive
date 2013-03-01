//
//  UTMessageView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "UTMessageView.h"
#import "UIView+Size.h"
#import "DefaultButton.h"

#define Margin 10.0f
#define ViewRation 1.5f
#define With 300.0f

@implementation UTMessageView

- (id)initWithFrame:(CGRect)frame title:(NSString *)title  message:(NSString *)message{
    self = [super initWithFrame:frame];
    if (self) {
        if (self.height > self.maxHeight) {
            self.height = self.maxHeight;
        }
        self.title = title;
        self.message = message;
        [self createLayout];
        [self createSubViews];
    }
    return self;
}

- (CGFloat)maxHeight {
    BOOL isLandscape = UIInterfaceOrientationIsLandscape(self.currentOrientation);
    
    return (Common.isIPad)
    ?
    (isLandscape) ? 400.0 : 500.0
    :
    (isLandscape) ? 200.0 : 300.0;
}

- (void)createLayout {
    // color and border
    self.layer.borderColor = [UIColor whiteColor].CGColor;
    self.layer.borderWidth = 2.0f;
    
    // on UTPopUp we're working with a backgroundView for the shadow effekt
    self.backgroundView.backgroundColor = [[UTThemeManager sharedTheme] backgroundColorForAlertView];
}

- (void)createSubViews {
    
    // TODO: flexible height!!
    
    CGFloat currentContentHeight = 0.0;
    CGFloat maxContentWidth = self.width - 2 * Margin;
    
    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(Margin, Margin, maxContentWidth, 0.0f)];
    titleLabel.backgroundColor = [UIColor clearColor];
    titleLabel.textColor = [[UTThemeManager sharedTheme] textColorForAlertView];
    titleLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    
    if (self.title) {
        titleLabel.text = self.title;
        titleLabel.font = [[UTThemeManager sharedTheme]boldFontOfSize:20.0f];
        CGSize size = [titleLabel.text sizeWithFont:titleLabel.font
                                  constrainedToSize:CGSizeMake(titleLabel.width, 0.0f)];
        titleLabel.height = size.height + 2 * Margin;
        titleLabel.textAlignment = UITextAlignmentCenter;
        currentContentHeight = titleLabel.height + titleLabel.frame.origin.y;
        [self addSubview:titleLabel];
    }
    
    CGFloat buttonWidth = (self.width - 2 * Margin);
    
    CGRect buttonFrame = CGRectMake(Margin, (self.height - DEFAULT_BUTTON_HEIGHT - Margin), buttonWidth, DEFAULT_BUTTON_HEIGHT);
    
    // OK
    DefaultButton *okButton = [[DefaultButton alloc]initWithFrame:buttonFrame];
    okButton.autoresizingMask = UIViewAutoresizingFlexibleTopMargin;
    [[UTThemeManager sharedTheme]setColorsForButtonStates:okButton];
    [okButton setTitle:[Common localizedString:@"Ok" withLocalisationPrefix:@"Simple"] forState:UIControlStateNormal];
    [okButton addTarget:self action:@selector(ok:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:okButton];
        
    CGFloat buttonsSpace = buttonFrame.size.height + 2 * Margin;
    
    if (self.message.length) {
        
        CGFloat messageBottomMargin = 2 * Margin;
        CGFloat minMessageContentHeight = (CGRectGetMinY(buttonFrame) - titleLabel.bottom) - Margin - messageBottomMargin;
        
        buttonsSpace = buttonFrame.size.height + Margin + messageBottomMargin;
        
        UITextView *textView = [[UITextView alloc] initWithFrame:CGRectMake(Margin,
                                                                            titleLabel.height + Margin,
                                                                            maxContentWidth, minMessageContentHeight)];
        textView.font = [[UTThemeManager sharedTheme]fontOfSize:16.0f];
        textView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        textView.backgroundColor = [UIColor clearColor];
        textView.textColor = [[UTThemeManager sharedTheme] textColorForAlertView];
        textView.text = self.message;
        textView.textAlignment = UITextAlignmentCenter;
        textView.editable = NO;
        
        [self addSubview:textView];
    }
}

- (void)ok:(id)sender {
    [self hide];
}
@end
