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

#define Margin 10.0

@interface UTAlertView()
@property (nonatomic, copy) NSString *okButtonTitle;
@property (nonatomic, copy) NSString *cancelButtonTitle;
@end

@implementation UTAlertView

- (id)initWithDefaultOkCancelButtonsAndTitle:(NSString *)title
                                     message:(NSString *)message
                                        onOk:(UTAlertViewOkBlock)ok
                                    onCancel:(UTAlertViewCancelBlock)cancel {
    
    return [self initWithTitle:title message:message
             cancelButtonTitle:[Common localizedString:@"Cancel" withLocalisationPrefix:@"Simple"]
                 okButtonTitle:[Common localizedString:@"Ok" withLocalisationPrefix:@"Simple"]
                          onOk:ok onCancel:cancel];
    
}

- (id)initWithDefaultSingleOkButtonAndTitle:(NSString *)title
                                    message:(NSString *)message
                                       onOk:(UTAlertViewOkBlock)ok
                                   onCancel:(UTAlertViewCancelBlock)cancel {
    return [self initWithTitle:title message:message
             cancelButtonTitle:nil
                 okButtonTitle:[Common localizedString:@"Ok" withLocalisationPrefix:@"Simple"]
                          onOk:ok onCancel:cancel];
    
}

-(id)initWithTitle:(NSString *)title message:(NSString *)message cancelButtonTitle:(NSString *)cancelButtonTitle okButtonTitle:(NSString *)okButtonTitle onOk:(UTAlertViewOkBlock)ok onCancel:(UTAlertViewCancelBlock)cancel {
    self = [self initWithFrame:CGRectMake(0, 0, 300, 200)];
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

- (void)createLayout {
    self.backgroundView = [[UTThemeManager sharedTheme] alertBackgroundImageView];
    
    // Alternate with color and border
    //    self.layer.borderColor = [UIColor whiteColor].CGColor;
    //    self.layer.borderWidth = 2.0f;
//    self.backgroundColor = [UIColor whiteColor];
}


- (void)createSubViews {
    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(Margin, Margin, self.width - 2 * Margin, 0.0)];
    titleLabel.backgroundColor = [UIColor clearColor];
    titleLabel.textColor = [[UTThemeManager sharedTheme] textColorForAlertView];
    titleLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth;

    if (self.title) {
        titleLabel.text = self.title;
        titleLabel.font = [[UTThemeManager sharedTheme]boldFontOfSize:20.0f];
        CGSize size = [titleLabel.text sizeWithFont:titleLabel.font
                                  constrainedToSize:CGSizeMake(titleLabel.width, 0.0f)];
        titleLabel.height = size.height;
        titleLabel.textAlignment = UITextAlignmentCenter;
    }

    [self addSubview:titleLabel];
    
    CGFloat buttonWidth = (self.width - 3 * Margin) / 2;
    
    if (!self.okButtonTitle.length
        && !self.cancelButtonTitle.length) {
        self.cancelButtonTitle = @"...";
    }
    
    if ((!self.cancelButtonTitle.length && self.okButtonTitle.length)
         ||(self.cancelButtonTitle.length && !self.okButtonTitle.length)) {
        buttonWidth = (self.width - 2 * Margin);
    }
    
    CGRect buttonFrame;
    
    if (self.message.length) {
        buttonFrame = CGRectMake(Margin,
                                 (self.height - DEFAULT_BUTTON_HEIGHT - Margin),
                                 buttonWidth,
                                 DEFAULT_BUTTON_HEIGHT);
    } else {
        // rest size w/o message so we could only have a title
        buttonFrame = CGRectMake(Margin,
                                 titleLabel.height + 2 * Margin,
                                 buttonWidth,
                                 DEFAULT_BUTTON_HEIGHT);
        self.height = buttonFrame.origin.y + buttonFrame.size.height + Margin;
    }

    // OK
    DefaultButton *okButton = [[DefaultButton alloc]initWithFrame:buttonFrame];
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
    [[UTThemeManager sharedTheme]setColorsForButtonStates:cancelButton];
    if (self.cancelButtonTitle) {
        [cancelButton setTitle:self.cancelButtonTitle forState:UIControlStateNormal];
        [cancelButton addTarget:self action:@selector(cancel:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:cancelButton];
    }

    if (self.message.length) {
        // Message (buttons have priority, the rest of the available space is for the message...)
        UILabel *messageLabel = [[UILabel alloc] initWithFrame:CGRectMake(Margin,
                                                                          titleLabel.height + Margin,
                                                                          self.frame.size.width - 2 * Margin,
                                                                          (cancelButton.top - titleLabel.bottom) - 2 * Margin)];
        messageLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth;
        messageLabel.numberOfLines = 0;
        messageLabel.backgroundColor = [UIColor clearColor];
        messageLabel.textColor = [[UTThemeManager sharedTheme] textColorForAlertView];
        messageLabel.text = self.message;
        messageLabel.textAlignment = UITextAlignmentCenter;
        [self addSubview:messageLabel];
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
