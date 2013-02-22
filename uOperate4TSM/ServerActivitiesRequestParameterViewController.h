//
//  ServerActivitiesRequestParameterViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"
#import "FormFieldCellDelegate.h"
#import "ServerActivity.h"

typedef enum RequestCommandType{
    RequestCommandTypeCancel,
    RequestCommandTypeReply
} RequestCommandType;

@class ServerActivitiesRequestParameterViewController;

@protocol ServerActivitiesRequestParameterViewControllerDelegate <NSObject>
- (void)commandForCurrentRequest:(NSString *)command atIndexPath:(NSIndexPath *)indexPath;
@end

@interface ServerActivitiesRequestParameterViewController : BaseUITableViewController<FormFieldCellDelegate>

@property (nonatomic, getter = isCancelPermanent) BOOL cancelPermanent;
@property (nonatomic, copy) NSString *volumeLabel;
@property (nonatomic, strong) ServerActivity *currentRequest;
@property (nonatomic) RequestCommandType currentRequestCommandType;
@property (nonatomic, strong) NSIndexPath *currentIndexPath;
@property (nonatomic, weak) id <ServerActivitiesRequestParameterViewControllerDelegate> delegate;
@property (nonatomic, strong)  UIBarButtonItem *cancelButton;
@property (nonatomic, strong)  UIBarButtonItem *doneButton;

- (id)initWithRequest:(ServerActivity *)request requestCommandType:(RequestCommandType)requestCommandType andIndexPath:(NSIndexPath *)indexPath;

@end
