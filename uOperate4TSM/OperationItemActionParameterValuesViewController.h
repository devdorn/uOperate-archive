//
//  OperationItemActionParameterValuesViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "TableViewWithInfoSectionViewController.h"
#import "NumericSelectViewCell.h"

@class OperationItemActionParameter;
@class OperationItemActionParameterValuesViewController;
@class OperationItemActionParameterValue;

@protocol OperationItemActionParameterValuesViewControllerDelegate <NSObject> 

-(void)operationItemActionParameterValuesViewController:(OperationItemActionParameterValuesViewController *)operationItemActionParameterValuesViewController 
                  didChangeOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;

@end


@interface OperationItemActionParameterValuesViewController : TableViewWithInfoSectionViewController 
<NumericCellDelegate, UISearchBarDelegate> {

    BOOL _isSearching;
    NSMutableArray *_filteredItems;
    BOOL _hasNoResults;
}

@property (nonatomic, strong) OperationItemActionParameter *operationItemActionParameter;
@property (nonatomic, strong) NSMutableArray *selectedItems;
@property (nonatomic, weak) id<OperationItemActionParameterValuesViewControllerDelegate> delegate;

- (void)setSelectedItem:(OperationItemActionParameterValue *)selectedItem; 
- (NSIndexPath *)selectedItem;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;

@end
