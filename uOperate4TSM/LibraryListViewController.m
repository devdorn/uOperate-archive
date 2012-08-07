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
#import "OperationItemActionParameterComplexValue.h"

@implementation LibraryListViewController

- (id)init {
    self = [super init];
    if (self) {
        [self setTitle:@"Libraries"];
        self.sortItems = [Library entitySortColumnTitles];
        [[self sortView] setSortItems:self.sortItems];
    }
    return self;
}


- (NSMutableArray *)fetchOperationItems {
    return [[OperationsStore sharedStore]fetchLibrariesForServer:self.currentServer];
}

- (NSArray *)operationItemActionsForSelectedOperationItems {
    if (!self.currentActions) {
        self.currentActions = [[NSArray alloc] init];
        self.currentActions = [Library operationItemActionsForOperationItems:[self selectedItems] 
                                                                andVersion:[[self currentServer] version]];
    }
    return self.currentActions;
} 

#pragma mark - SortViewDelegate

- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
    // XLog(@"Sort witdh %d %@", index, sortDirection);
    
    KeyLabelValue *item = [self.sortItems objectAtIndex:index];
    if (item) {
        //  XLog(@"Found: %@, sort by %@", [item label], [item key]);
        [[self sourceItems] sortUsingDescriptors:[Library sortDescriptorsForKey:[item key] sortDirection:sortDirection]];
        [[self tableView] reloadData];
    }       
}

- (NSString *)keyPrefixForSavedSortParameters {
    return @"Library";
}

#pragma mark - OperationItemActionParametersViewControllerDelegate
- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction {
//    XLog();
    
    if (!operationItemAction) {
        return;
    }

//     XLog(@"Check, and maybe change Values of dependent Parameters from Action: %@", [operationItemAction name]);

    // ### checkin libvolume ###
    if ([operationItemAction.name isEqualToString:@"CHECKIn LIBVolume"]) {
        NSString *currentSearchValue = nil;
        OperationItemActionParameter *searchParameter =  [operationItemAction operationItemActionParameterForName:@"SEARCH"];
        currentSearchValue = searchParameter.parameterValue.operationItemActionParameterValue.content;
        
        // Library type handling at this point only for better testability ("should" never be possible to get bulk for none SCSI Libraries)
        // and in this case we don't have pre-defined values, so the type check isn't done on creation of the actions (operationItemActionsForOperationItems...)
        if ([currentSearchValue isEqualToString:@"Bulk"]
            && ![((Library *)[operationItemAction.operationItems objectAtIndex:0]).libraryType isEqualToString:@"SCSI"]) {
            searchParameter.parameterValue = nil;
            currentSearchValue = nil;
        }
        
        // ## volume_name only if SEARCH=No/not set
        OperationItemActionParameter *volumeNameParameter =  [operationItemAction operationItemActionParameterForName:@"volume_name"];

        if (currentSearchValue && ![currentSearchValue isEqualToString:@"No"]) {
            volumeNameParameter.parameterValue = nil;
            volumeNameParameter.hidden = YES;
        } else {
            volumeNameParameter.hidden = NO;
        }
    }
}

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionPropertiesViewController canAcceptOperationItemActionParameterValuesOfOperationItemAction:(OperationItemAction *)operationItemAction {
    
    BOOL result = NO;
    
    // DUMMY!!
    for (OperationItemActionParameterGroup *group in operationItemAction.parameterGroups) {
        for (OperationItemActionParameter *param in group.parameters) {
//            XLog(@"Validate Values of: %@", [param name]);
            param.validParameterValue = YES;
            if ([param.parameterValue.operationItemActionParameterValues count] > 0) {
                result = YES;
            }
        }
    }
    
    return result;
}

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController didChangeOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction {
    
    if (operationItemAction) {
        [operationItemAction saveChoosenParameterValuesAsUserDefault];
        // DO something
        //        XLog(@"Done with operationItemAction %@", [operationItemAction name]);
    } else {
        //        XLog(@"Cancel");
    }
    
    [self dismissModalViewControllerAnimated:YES];
}


#pragma mark - TableView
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
    
    if ([[self selectedItems] containsObject:library]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];    
        [self deselectCell:cell];
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    //    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    Library *selectedLibrary = [[self sourceItems] objectAtIndex:indexPath.row];
    
    [self selectTableViewCellForCurrentItem:selectedLibrary forMaxiumSelectionCount:1 atIndexPath:indexPath];
    
    // Update status bar
    [self updateStatusBarItemStatistic];

    // TODO: Async!
    self.currentActions = nil;
    self.currentActions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([self.currentActions count] > 0)];
}

@end
