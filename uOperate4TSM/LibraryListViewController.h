//
//  LibraryListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseOperationsViewController.h"
#import "SortView.h"

@interface LibraryListViewController : BaseOperationsViewController<SortViewDelegate> {
    NSMutableArray *_sourceItems;
    
    UIBarButtonItem *_sortBarButton;
    SortView *_sortView;
    NSArray *_sortItems;
}
    
@end
