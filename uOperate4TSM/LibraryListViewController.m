//
//  LibraryListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LibraryListViewController.h"
#import "OperationsStore.h"
#import "Library.h"
#import "OperationItemCell.h"
#import "KeyLabelValue.h"
#import "Server.h"

#import "OperationItemActionParametersViewController.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"

@implementation LibraryListViewController

- (id)initServer:(Server *)server {
    self = [super initWithServer:server];
    if (self) {
        [self setTitle:@"Libraries"];
        _sortItems = [Library entitySortColumnTitles];

        [self setSortView:[[SortView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 60.0) 
                                             andSortItems:_sortItems]];
        [[self sortView] setDelegate:self];
        [[self view] addSubview:[self sortView]];
        
        [[self sortView] triggerSortWithCurrentValues];

    }
    return self;
}

- (void)refreshData:(id)sender {
    [self setSourceItems:[[OperationsStore sharedStore]fetchLibrariesForServer:[self currentServer]]];
    //trigger sort!
    if ([self sortView]) {
        [[self sortView] triggerSortWithCurrentValues];        
    }
}

- (NSArray *)operationItemActionsForSelectedOperationItems {
    Library *library = [[self sourceItems] objectAtIndex:[[[self tableView] indexPathForSelectedRow] row]];
    NSArray *result = [Library operationItemActionsForOperationItems:[NSArray arrayWithObject:library] 
                                                          andVersion:[[self currentServer] version]];
    return result;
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

#pragma mark - ActionSheetDelegate

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
    //    XLog(@"%@ Button Index: %d", NSStringFromSelector(_cmd), buttonIndex);
    
    // Identifier the actions
    if ([actionSheet tag] == ActionsDialogTagNumber) {
        // TestDialogs
        if ([actionSheet cancelButtonIndex] != buttonIndex) {
            
            
            NSArray *parameters = [self operationItemActionsForSelectedOperationItems];
            // TODO: mke this call save!
            OperationItemAction *action = [parameters objectAtIndex:buttonIndex];
            
            
            OperationItemActionParametersViewController *actionParametersController = [[OperationItemActionParametersViewController alloc] initWithOperationItemAction:action];
            [actionParametersController setDelegate:self];
            
            UINavigationController *navigationController = [[UINavigationController alloc]
                                                            initWithRootViewController:actionParametersController];
            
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
- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction {
    XLog(@"%@", NSStringFromSelector(_cmd));    

    if (operationItemAction) {
        XLog(@"Check, and maybe change Values of dependent Parameters from Action: %@", [operationItemAction name]);
        
        // DUMMY!
       
        OperationItemActionParameter *paramCheckLabel = [operationItemAction operationItemActionParameterForName:@"CHECKLabel"];
        if ([paramCheckLabel.parameterValue.content isEqual:@"Barcode"]) {
            OperationItemActionParameter *paramMAXProcess = [operationItemAction operationItemActionParameterForName:@"MAXProcess"];    
            paramMAXProcess.parameterValue.content = [NSNumber numberWithInt:150471];
        }
    }
}

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController didChangeOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction {
    
    if (operationItemAction) {
        // DO something
        XLog(@"Done with operationItemAction %@", [operationItemAction name]);
    }else {
        XLog(@"Cancel");
    }
    
    [self dismissModalViewControllerAnimated:YES];
}

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionPropertiesViewController canAcceptOperationItemActionParameterValuesOfOperationItemAction:(OperationItemAction *)operationItemAction {
    
    for (OperationItemActionParameterGroup *group in operationItemAction.parameterGroups) {
        for (OperationItemActionParameter *param in group.parameters) {
            XLog(@"Validate Values of: %@", [param name]);
        }
    }
    return YES;
}

#pragma mark - TableView

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
//    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    Library *selectedLibrary = [[self sourceItems] objectAtIndex:indexPath.row];
    [[self selectedItems] removeAllObjects];
    [[self selectedItems] addObject:selectedLibrary];
    
    NSArray *actions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([actions count] > 0)];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [[self sourceItems] count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    [cell setDelegate:self];
    
    // DUMMY!!
    if (indexPath.row % 2 == 0) {
       [cell setHideProcessIndicatorButton:YES]; 
    } else {
       [cell setHideProcessIndicatorButton:NO];  
    }
    
    Library *library = [[self sourceItems] objectAtIndex:[indexPath row]];
    [[cell headlineLabel]setText:[library libraryName]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:[library libraryType], [library primaryLibMgr], [library externalMgr], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    [[cell subline2Label]setText:[library librarySerial]];
    
    return cell;
}

@end
