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
#import "OperationItemAction.h"
#import "Server.h"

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
    [self setSourceItems:[[OperationalStore sharedStore]fetchLibrariesForServer:[self currentServer]]];
    //trigger sort!
    [_sortView triggerSortWithCurrentValues];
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
        [[self sourceItems] sortUsingDescriptors:[Library sortDescriptorsForKey:[item key] sortDirection:sortDirection]];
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

- (NSArray *)operationItemActionsForSelectedOperationItems {
    Library *lib = [[self sourceItems] objectAtIndex:[[[self tableView] indexPathForSelectedRow] row]];
    NSArray *result = [Library operationItemActionsForOperationItems:[NSArray arrayWithObject:lib] 
                        andVersion:[[self currentServer]version]];
    return result;
}


#pragma mark - ActionSheetDelegate

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
    //    XLog(@"%@ Button Index: %d", NSStringFromSelector(_cmd), buttonIndex);
    
    // Identifier the actions
    if ([actionSheet tag] == ActionsDialogTagNumber) {
        // TestDialogs
        if ([actionSheet cancelButtonIndex] != buttonIndex) {
                NSArray *arr = [[NSArray alloc] 
                                initWithObjects:
                                @"Value1",
                                @"Value2",
                                @"Value3",
                                @"Value4",
                                nil];
                
                OperationItemActionParametersViewController *dummy = [[OperationItemActionParametersViewController alloc] initWithActionParameters:arr];
                [dummy setTitle:[actionSheet buttonTitleAtIndex:buttonIndex]];
                [dummy setDelegate:self];
                
                UINavigationController *navigationController = [[UINavigationController alloc]
                                                                initWithRootViewController:dummy];
                
                [navigationController setModalPresentationStyle:UIModalPresentationFormSheet];
                [navigationController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
                
                [self presentViewController:navigationController animated:YES completion: nil];
        
        }
    } else if (buttonIndex == 0) { // OK!
       
        if ([[self selectedItems] count] > 0) {
            [[self tableView] reloadData];
        }
    }
}

#pragma mark - OperationItemActionParametersViewControllerDelegate
- (void)actionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController
                   didChangeParameters:(NSArray *)parameters {
    
}

- (BOOL)actionParametersViewController:(OperationItemActionParametersViewController *)actionPropertiesViewController 
canAcceptValuesOfActionsParameters:(NSArray *)parameters {
    return YES;
}

#pragma mark - TableView

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
//    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
//    Library *selectedLibrary = [[self sourceItems] objectAtIndex:indexPath.row];
    
    NSArray *actions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([actions count] > 0)];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [[self sourceItems] count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    Default1Cell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    [cell setController:self];
    [cell setTableView:tableView];
    [cell setHideAdditionalInfoLabel:YES];
    
    Library *library = [[self sourceItems] objectAtIndex:[indexPath row]];
    [[cell headlineLabel]setText:[library libraryName]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:[library libraryType], [library primaryLibMgr], [library externalMgr], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    [[cell subline2Label]setText:[library librarySerial]];
    
    return cell;
}

@end
