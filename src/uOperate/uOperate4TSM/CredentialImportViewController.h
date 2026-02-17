//
//  CredentialImportViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

typedef enum {
    CredentialImportStatusCancelled,
    CredentialImportStatusFailed,
    CredentialImportStatusSucceeded
} CredentialImportStatus;

@class CredentialImportViewController;

@protocol CredentialImportViewControllerDelegate <NSObject>

@required

- (void)credentialImportViewController:(CredentialImportViewController *)credentialImportViewController didImportWithStatus:(CredentialImportStatus)status;
@end

@interface CredentialImportViewController : UIViewController<UITextFieldDelegate>

@property (weak, nonatomic) IBOutlet UILabel *descriptionLabel;
@property (weak, nonatomic) IBOutlet UITextField *passwordTextField;
@property (weak, nonatomic) IBOutlet UILabel *passwordIncorrectLabel;

@property (nonatomic, copy, readonly)  NSData *data;
@property (nonatomic, copy, readonly)  NSString *type;
@property (nonatomic, weak) id<CredentialImportViewControllerDelegate> delegate;
@property (nonatomic, readonly) BOOL isPKCS12;

+ (NSSet *)supportedMIMETypes;

- (id)initWithCredentialData:(NSData *)data type:(NSString *)type;

- (IBAction)import:(id)sender;
- (IBAction)cancel:(id)sender;

@end
