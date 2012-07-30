//
//  ListFilterListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"
#import "FormFieldCellDelegate.h"

@class ListFilterProperty; 

typedef enum {
 ListFilterPresentationModeFilterList,
 ListFilterPresentationModeFilterPossibleValues
}ListFilterPresentationMode;

@class ListFilterListViewController;

@protocol ListFilterListViewControllerDelegate <NSObject>
- (void)listFilterListViewController:(ListFilterListViewController *)listFilterListViewController doneFiltering:(BOOL)done;
@end

@interface ListFilterListViewController : BaseUITableViewController<FormFieldCellDelegate> {
    NSMutableArray *_previousListFilterProperties;
}

@property (nonatomic) ListFilterPresentationMode listFilterPresentationMode;
@property (nonatomic, strong) NSMutableArray *listFilterProperties;
@property (nonatomic, strong) ListFilterProperty *currentListFilterProperty;
@property (nonatomic, strong)  UIBarButtonItem *cancelButton;
@property (nonatomic, strong)  UIBarButtonItem *doneButton;
@property (nonatomic, weak) id <ListFilterListViewControllerDelegate> delegate;


- (id)initWithListFilterProperties:(NSMutableArray *)listFilterProperties andStyle:(UITableViewStyle)style;
- (id)initWithListFilterProperties:(NSMutableArray *)listFilterProperties;
- (id)initWithListFilterProperty:(ListFilterProperty *)listFilterProperty andStyle:(UITableViewStyle)style;
- (id)initWithListFilterProperty:(ListFilterProperty *)listFilterProperty;


@end
