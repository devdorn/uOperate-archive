//
//  OperationItemActionParameterValuesViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationItemActionParameterValuesTableViewController.h"
#import "FormFieldCellDelegate.h"
#import "BaseTextViewCell.h"


@class OperationItemActionParameterValue;

@interface OperationItemActionParameterValuesViewController : BaseOperationItemActionParameterValuesTableViewController <FormFieldCellDelegate, TextViewCellDelegate, UISearchBarDelegate> {
}

@end
