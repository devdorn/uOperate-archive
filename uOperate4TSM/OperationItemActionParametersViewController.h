//
//  OperationItemActionParametersViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseViewController.h"
#import "OperationItemActionParametersViewControllerDelegate.h"

@interface OperationItemActionParametersViewController : BaseViewController {
    UIBarButtonItem *_cancelButton;
    UIBarButtonItem *_doneButton;
    NSMutableArray *_changedActionParameters;
}

- (id)initWithActionParameters:(NSArray *)actionParameters;
@property (nonatomic, weak) id<OperationItemActionParametersViewControllerDelegate> delegate;
@property (nonatomic, strong) NSArray *actionParameters;

@end
