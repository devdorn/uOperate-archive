//
//  OperationItemActionParameterValuesViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationItemActionParameterValuesViewController.h"
#import "FormFieldTableViewCellDelegate.h"

@class OperationItemActionParameterValue;

@interface OperationItemActionParameterValuesViewController : BaseOperationItemActionParameterValuesViewController <UITableViewDataSource, UITableViewDelegate, FormFieldTableViewCellDelegate, UISearchBarDelegate> {

    BOOL _isSearching;
    NSMutableArray *_filteredItems;
    BOOL _hasNoResults;
}

@property (nonatomic, strong) NSMutableArray *selectedItems;
@property (nonatomic, strong) UITableView *tableView;

- (void)setSelectedItem:(OperationItemActionParameterValue *)selectedItem; 
- (NSIndexPath *)selectedItem;

@end
