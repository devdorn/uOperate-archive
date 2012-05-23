//
//  RefreshableUITable.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"
#import "EGORefreshTableHeaderView.h"

@interface RefreshableUITableViewController : BaseUITableViewController<EGORefreshTableHeaderDelegate>
{
    EGORefreshTableHeaderView *_refreshHeaderView;

    //  Reloading var should really be your tableviews datasource
	//  Putting it here for demo purposes 
	BOOL _reloading;

}

- (void)reloadTableViewDataSource;
- (void)doneLoadingTableViewData;

@end
