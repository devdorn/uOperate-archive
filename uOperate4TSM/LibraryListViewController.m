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
#import "Default1Cell.h"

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
    _sourceItems = [[OperationalStore sharedStore]fetchLibrariesForServer:[self currentServer]];
}

#pragma mark - OperationsViewControllerDataSource

- (id<OperationItemDetail>)operationsViewController:(UIViewController *)viewController 
               operationsDetailForRowAtIndexPath:(NSIndexPath *)indexPath {
    Library *detail = [_sourceItems objectAtIndex:[indexPath row]];
    return detail;
}


#pragma mark - TableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [_sourceItems count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    Default1Cell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    [cell setController:self];
    [cell setTableView:tableView];
    
    Library *library = [_sourceItems objectAtIndex:[indexPath row]];
    
    // DUMMY!!
    if (indexPath.row % 2 == 0) {
        int num = rand();
        if (num % 2 == 0) {
            [[cell additionalInfoLabel] setText:@"waiting..."];
            [[cell additionalInfoLabel] setTextColor:[UIColor yellowColor]];
            [[cell additionalInfoLabel] setShadowColor:[UIColor grayColor]];
            [[cell additionalInfoLabel] setShadowOffset:CGSizeMake(0.2, 0.2)];
        } else {
            [[cell additionalInfoLabel] setText:@"running..."];
            [[cell additionalInfoLabel] setTextColor:[UIColor greenColor]];
            [[cell additionalInfoLabel] setShadowColor:[UIColor grayColor]];
            [[cell additionalInfoLabel] setShadowOffset:CGSizeMake(0.2, 0.2)];
        }
    } else {
        [[cell additionalInfoLabel] setText:@""];
    }
    
    if ([[[cell additionalInfoLabel]text]length] > 0) {
        [cell setHideAdditionalInfoLabel:NO];
    }else {
        [cell setHideAdditionalInfoLabel:YES];
    }
    
    [[cell headlineLabel]setText:[library libraryName]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:[library libraryType], [library primaryLibMgr], [library externalMgr], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    [[cell subline2Label]setText:[library librarySerial]];
    
    return cell;
}

@end
