//
//  AlertView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "UTAlertView.h"
#import "DefaultButton.h"
#import "UIView+Size.h"

#define Margin 10.0f
#define ViewRation 1.5f
#define With 300.0f

@interface UTAlertView()

@property (nonatomic, copy) NSString *okButtonTitle;
@property (nonatomic, copy) NSString *cancelButtonTitle;

@end

@implementation UTAlertView

- (id)initSimpleErrorDialogWithMessage:(NSString *)message
                                       onOk:(UTAlertViewOkBlock)ok {
    return [self initWithTitle:[Common localizedString:@"Error" withLocalisationPrefix:@"Simple"] message:message
             cancelButtonTitle:nil
                 okButtonTitle:[Common localizedString:@"Ok" withLocalisationPrefix:@"Simple"]
                          onOk:ok onCancel:nil];
    
}

- (id)initWithDefaultSingleOkButtonAndTitle:(NSString *)title
                                    message:(NSString *)message
                                       onOk:(UTAlertViewOkBlock)ok {
    return [self initWithTitle:title message:message
             cancelButtonTitle:nil
                 okButtonTitle:[Common localizedString:@"Ok" withLocalisationPrefix:@"Simple"]
                          onOk:ok onCancel:nil];
    
}

- (id)initWithDefaultOkCancelButtonsAndTitle:(NSString *)title
                                     message:(NSString *)message
                                        onOk:(UTAlertViewOkBlock)ok
                                    onCancel:(UTAlertViewCancelBlock)cancel {
    
    return [self initWithTitle:title message:message
             cancelButtonTitle:[Common localizedString:@"Cancel" withLocalisationPrefix:@"Simple"]
                 okButtonTitle:[Common localizedString:@"Ok" withLocalisationPrefix:@"Simple"]
                          onOk:ok onCancel:cancel];
    
}

-(id)initWithTitle:(NSString *)title message:(NSString *)message cancelButtonTitle:(NSString *)cancelButtonTitle okButtonTitle:(NSString *)okButtonTitle onOk:(UTAlertViewOkBlock)ok onCancel:(UTAlertViewCancelBlock)cancel {
    self = [self initWithFrame:CGRectMake(0, 0, With, With/ViewRation)];
    if (self) {
        self.title = title;
        self.message = message;
        self.okButtonTitle = okButtonTitle;
        
        self.cancelButtonTitle = cancelButtonTitle;
        
        self.okBlock = ok;
        self.cancelBlock = cancel;

        [self createSubViews];
        [self createLayout];
        
        self.showAnimationBlock = ^(UTPopup *view) {
            view.window.transform = CGAffineTransformMakeScale(0.5, 0.5);
            view.window.alpha = 0.0f;
            
            __block UIWindow *animationWindow = view.window;
            
            [UIView animateWithDuration:0.2f delay:0.0f options:UIViewAnimationCurveEaseInOut animations:^() {
                animationWindow.transform = CGAffineTransformMakeScale(1.1f, 1.1f);
                animationWindow.alpha = 1.0f;
            } completion:^(BOOL finished) {
                [UIView animateWithDuration:0.2f delay:0.0f options:UIViewAnimationCurveEaseInOut animations:^() {
                    animationWindow.transform = CGAffineTransformMakeScale(1.0f, 1.0f);
                } completion:^(BOOL finished) {}];
            }];
        };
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
    // Performance?
//    self.backgroundView = [[UTThemeManager sharedTheme] alertBackgroundImageView];
    
    // color and border
    self.layer.borderColor = [UIColor whiteColor].CGColor;
    self.layer.borderWidth = 2.0f;
    
    // on UTPopUp we're working with a backgroundView for the shadow effekt
    self.backgroundView.backgroundColor = [[UTThemeManager sharedTheme] backgroundColorForAlertView];
}


- (void)createSubViews {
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
    
    CGFloat buttonWidth = (self.width - 3 * Margin) / 2;
    
    if (!self.okButtonTitle.length
        && !self.cancelButtonTitle.length) {
        self.cancelButtonTitle = @"...";
    }
    
    if ((!self.cancelButtonTitle.length && self.okButtonTitle.length)
         ||(self.cancelButtonTitle.length && !self.okButtonTitle.length)) {
        buttonWidth = maxContentWidth;
    }
    
    CGRect buttonFrame;
    
    if (self.message.length) {
        buttonFrame = CGRectMake(Margin,
                                 (self.height - DEFAULT_BUTTON_HEIGHT - Margin),
                                 buttonWidth,
                                 DEFAULT_BUTTON_HEIGHT);
    } else {
        // reset size w/o message so we could only have a title
        buttonFrame = CGRectMake(Margin,
                                 titleLabel.height + 2 * Margin,
                                 buttonWidth,
                                 DEFAULT_BUTTON_HEIGHT);
        self.height = buttonFrame.origin.y + buttonFrame.size.height + Margin;
    }

    // OK
    DefaultButton *okButton = [[DefaultButton alloc]initWithFrame:buttonFrame];
    okButton.autoresizingMask = UIViewAutoresizingFlexibleTopMargin;
    [[UTThemeManager sharedTheme]setColorsForButtonStates:okButton];
    if (self.okButtonTitle) {
        [okButton setTitle:self.okButtonTitle forState:UIControlStateNormal];
        [okButton addTarget:self action:@selector(ok:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:okButton];

        // extend the x coordinate for the next button
        buttonFrame = CGRectMake(okButton.right + Margin,
                                 buttonFrame.origin.y,
                                 buttonFrame.size.width,
                                 buttonFrame.size.height);
    }
    
    // Cancel
    DefaultButton *cancelButton = [[DefaultButton alloc] initWithFrame:buttonFrame];
    cancelButton.autoresizingMask = UIViewAutoresizingFlexibleTopMargin;
    [[UTThemeManager sharedTheme]setColorsForButtonStates:cancelButton];
    if (self.cancelButtonTitle) {
        [cancelButton setTitle:self.cancelButtonTitle forState:UIControlStateNormal];
        [cancelButton addTarget:self action:@selector(cancel:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:cancelButton];
    }

    CGFloat buttonsSpace = buttonFrame.size.height + 2 * Margin;
    
    if (self.message.length) {
        CGFloat messageBottomMargin = 2 * Margin;
        CGFloat minMessageContentHeight = (CGRectGetMinY(buttonFrame) - titleLabel.bottom) - Margin - messageBottomMargin;
        
        buttonsSpace = buttonFrame.size.height + Margin + messageBottomMargin;
        
        // Message (buttons have priority, the rest of the available space is for the message...)
        UILabel *messageLabel = [[UILabel alloc] initWithFrame:CGRectMake(Margin,
                                                                          titleLabel.height + Margin,
                                                                          maxContentWidth, minMessageContentHeight)];
        messageLabel.font = [[UTThemeManager sharedTheme]fontOfSize:16.0f];
        messageLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        messageLabel.numberOfLines = 0;
        messageLabel.backgroundColor = [UIColor clearColor];
        messageLabel.textColor = [[UTThemeManager sharedTheme] textColorForAlertView];
        messageLabel.text = self.message;
        messageLabel.textAlignment = UITextAlignmentCenter;
        
        CGSize messageLabelSize = [messageLabel sizeThatFits:CGSizeMake(maxContentWidth, 0)];
        
        // we need to use the button frame again, since we are stretching (UIViewAutoresizingFlexibleTopMargin)
        CGFloat virtualHeight = messageLabelSize.height + currentContentHeight + buttonsSpace;

        if ((virtualHeight > self.height)) {
            if ((virtualHeight > self.maxHeight)) {
                // we need to use the button frame, because we are stretching (UIViewAutoresizingFlexibleTopMargin)
                messageLabelSize.height = self.maxHeight - currentContentHeight - buttonsSpace;
            }
        }
        
        messageLabel.size = messageLabelSize;
        if (messageLabel.width < maxContentWidth) {
            messageLabel.width = maxContentWidth;
        }
        
        // we need to use the button frame, because we are stretching (UIViewAutoresizingFlexibleTopMargin)
        currentContentHeight = messageLabel.height + messageLabel.frame.origin.y + buttonsSpace;
        self.height += (currentContentHeight - self.height);
        
        [self addSubview:messageLabel];
    } else {
        currentContentHeight += buttonsSpace;
        self.height = currentContentHeight;
    }
}

- (void)ok:(id)sender {
    if (self.okBlock) {
        self.okBlock();
    }
    [self hide];
}

- (void)cancel:(id)sender {
    if (self.cancelBlock) {
        self.cancelBlock();
    }
    [self hide];
}

@end
