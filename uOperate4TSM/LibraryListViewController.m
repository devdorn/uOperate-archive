//
//  LibraryListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LibraryListViewController.h"
#import "OperationalStore.h"
#import "Library.h"

@implementation LibraryListViewController

- (id)init {
    self = [super init];
    if (self) {
        [self setTitle:@"Libraries"];
        [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:[self refreshButton], nil] 
                                             animated:YES];
    }
    return self;
}

- (void)refreshData:(id)sender {
    _sourceItems = [[OperationalStore sharedStore]fetchDrivesForServer:[self currentServer]];
}

#pragma mark - OperationsViewControllerDataSource

- (id<OperationsDetail>)operationsViewController:(UIViewController *)viewController 
               operationsDetailForRowAtIndexPath:(NSIndexPath *)indexPath {
    Library *detail = [_sourceItems objectAtIndex:[indexPath row]];
    return detail;
}


@end
