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
#import "KeyLabelValue.h"

@implementation LibraryListViewController

- (id)init {
    self = [super init];
    if (self) {
        [self setTitle:@"Libraries"];
        _sortBarButton = [[UIBarButtonItem alloc] 
                          initWithBarButtonSystemItem:UIBarButtonSystemItemOrganize
                          target:self
                          action:@selector(toggleSortBar:)];        
        [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:[self refreshButton], _sortBarButton, nil] 
                                             animated:YES];
        
        _sortItems = [Library entitySortColumnTitles];
        _sortView = [[SortView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 60.0) 
                                       andSortItems:_sortItems];
        _sortView.delegate = self;
        [[self view] addSubview:_sortView];

    }
    return self;
}

- (void)refreshData:(id)sender {
    _sourceItems = [[OperationalStore sharedStore]fetchLibrariesForServer:[self currentServer]];
    
    if ([_sortView isHidden]) {
        [[self tableView] reloadData];
    }else {
        //trigger sort!
        [_sortView triggerSortWithCurrentValues];
    }
}

- (void)toggleSortBar:(id)sender {
    if (_sortView.isHidden) {
        [_sortView setHidden:NO animated:YES];
    } else {
        [_sortView setHidden:YES animated:YES];
    }
}

#pragma mark - SortViewDelegate
- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
    // XLog(@"Sort witdh %d %@", index, sortDirection);
    
    KeyLabelValue *item = [_sortItems objectAtIndex:index];
    if (item) {
        //  XLog(@"Found: %@, sort by %@", [item label], [item key]);
        [_sourceItems sortUsingDescriptors:[Library sortDescriptorsforKey:[item key] sortDirection:sortDirection]];
        [[self tableView] reloadData];
    }       
}

- (void)sortView:(SortView *)sortView didHide:(BOOL)hide {
    //    XLog(@"%@", NSStringFromSelector(_cmd));  
    CGRect tableFrame = self.tableView.frame;
    [[self tableView]setFrame:CGRectMake(tableFrame.origin.x, 
                                         0, 
                                         tableFrame.size.width, 
                                         tableFrame.size.height)];
}

- (void)sortView:(SortView *)sortView didShowWithRect:(CGRect)rect {
//    XLog(@"%@", NSStringFromSelector(_cmd));  
    CGRect tableFrame = self.tableView.frame;
    [[self tableView]setFrame:CGRectMake(tableFrame.origin.x, 
                                         rect.size.height + rect.origin.y, 
                                         tableFrame.size.width, 
                                         tableFrame.size.height)];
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
