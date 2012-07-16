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

@class OperationItemActionParameterValue;

@interface OperationItemActionParameterValuesViewController : BaseOperationItemActionParameterValuesTableViewController < FormFieldCellDelegate, UISearchBarDelegate> {

    BOOL _isSearching;
    NSMutableArray *_filteredItems;
    BOOL _hasNoResults;
}

@end
