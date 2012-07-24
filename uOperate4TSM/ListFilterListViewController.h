//
//  ListFilterListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"

@class ListFilterProperty; 

typedef enum {
 ListFilterPresentationModeFilterList,
 ListFilterPresentationModeFilterPossibleValues
}ListFilterPresentationMode;

@interface ListFilterListViewController : BaseUITableViewController

@property (nonatomic) ListFilterPresentationMode listFilterPresentationMode;
@property (nonatomic, strong) NSMutableArray *listFilterProperties;
@property (nonatomic, strong) ListFilterProperty *currentListFilterProperty;

- (id)initWithListFilterProperties:(NSMutableArray *)listFilterProperties andStyle:(UITableViewStyle)style;
- (id)initWithListFilterProperties:(NSMutableArray *)listFilterProperties;
- (id)initWithListFilterProperty:(ListFilterProperty *)listFilterProperty andStyle:(UITableViewStyle)style;
- (id)initWithListFilterProperty:(ListFilterProperty *)listFilterProperty;


@end
