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

-(id)initWithTitle:(NSString *)title message:(NSString *)message cancelButtonTitle:(NSString *)cancelButtonTitle okButtonTitle:(NSString *)okButtonTitle onOk:(AlertViewOkBlock)ok onCancel:(AlertViewCancelBlock)cancel {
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
    
    CGRect buttonFrame = CGRectMake(Margin,
                                    (self.height - DEFAULT_BUTTON_HEIGHT - Margin),
                                    (self.width - 3 * Margin) / 2,
                                    DEFAULT_BUTTON_HEIGHT);
    
    // OK
    DefaultButton *okButton = [[DefaultButton alloc]initWithFrame:buttonFrame];
    [[UTThemeManager sharedTheme]setColorsForButtonStates:okButton];
    if (self.okButtonTitle) {
        [okButton setTitle:self.okButtonTitle forState:UIControlStateNormal];
    }

    [okButton addTarget:self action:@selector(ok:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:okButton];
    
    // Cancel
    DefaultButton *cancelButton = [[DefaultButton alloc] initWithFrame:CGRectMake(okButton.right + Margin,
                                                                                  buttonFrame.origin.y,
                                                                                  buttonFrame.size.width,
                                                                                  buttonFrame.size.height)];
    [[UTThemeManager sharedTheme]setColorsForButtonStates:cancelButton];
    if (self.cancelButtonTitle) {
        [cancelButton setTitle:self.cancelButtonTitle forState:UIControlStateNormal];
    }

    [cancelButton addTarget:self action:@selector(cancel:) forControlEvents:UIControlEventTouchUpInside];
    
    [self addSubview:cancelButton];
    
    // Message (buttons have priority, the rest of the available space is for the message...)
    UILabel *messageLabel = [[UILabel alloc] initWithFrame:CGRectMake(Margin,
                                                                      titleLabel.height + Margin,
                                                                      self.frame.size.width - 2 * Margin,
                                                                      (cancelButton.top - titleLabel.bottom) - 2 * Margin)];
    messageLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    messageLabel.numberOfLines = 0;
    messageLabel.backgroundColor = [UIColor clearColor];
    messageLabel.textColor = [[UTThemeManager sharedTheme] textColorForAlertView];
    
    if (self.message) {
        messageLabel.text = self.message;
        messageLabel.textAlignment = UITextAlignmentCenter;
    }
    [self addSubview:messageLabel];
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
