//
//  LibraryVolumeListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LibraryVolumeListViewController.h"
#import "LibraryVolume.h"
#import "OperationsStore.h"
#import "KeyLabelValue.h"
#import "TsmServer.h"
#import "Library.h"
#import "ListFilterProperty.h"
#import "SettingsStoreUserDefaults.h"
#import "BaseCell.h"
#import "DefaultButton.h"

#import "SVProgressHUD.h"

@implementation LibraryVolumeListViewController

- (id)initWithOperationItem:(BaseOperationItem *)operationItem {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        self.sourceItemClass = [LibraryVolume class];
        // we are only shown in the context of a Library, therefore we are shown in a popUp an ther, we have
        // a simpler table layout. So reset the baseclass stuff
        self.tableView.separatorColor = [[UTThemeManager sharedTheme]tableBackgroundColor];
        self.tableView.backgroundColor = [[UTThemeManager sharedTheme]tableBackgroundColor];

        self.currentLibrary = (Library *) operationItem;
        self.currentServer = self.currentLibrary.server;
        
        self.title = [Common localizedString:@"Library Volumes" withLocalisationPrefix:@"LibraryVolumeListViewController"];
        
        self.selectionMode = LibraryVolumesSelectionModeNone;

        [self initSortView];
        // we need to re-init navigation bar, because of selectionMode dependencys
        [self initNavigationBar];
    }
    return self;
}

- (id)initWithLibrary:(Library *)library selectionMode:(LibraryVolumesSelectionMode)selectionMode andPreSelectedLibraryVolumes:(NSArray *)preselectedLibraryVolumeNames {
    self = [self initWithOperationItem:library];
    if (self) {
        self.selectionMode = selectionMode;
        
        // we need to re-init navigation bar, bacause of selectionMode dependencys
        [self initNavigationBar];

        if (preselectedLibraryVolumeNames.count) {
            _preselectedLibraryVolumeNames = preselectedLibraryVolumeNames;
            _canPreselect = YES;
        }
    }
    return self;    
}

- (void)initNavigationBar {
    self.cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel
                                                                  target:self 
                                                                  action:@selector(cancel:)];

    self.refreshButton = [[UIBarButtonItem alloc]
                          initWithBarButtonSystemItem:UIBarButtonSystemItemRefresh
                          target:self
                          action:@selector(refreshData:)];
    self.refreshButton.accessibilityLabel = @"Refresh";
    
    self.sortButton = [[UIBarButtonItem alloc]
                       initWithTitle:@"Sort" style:UIBarButtonItemStylePlain
                       target:self
                       action:@selector(toggleSortBar:)];
    self.sortButton.accessibilityLabel = @"Sort";
    
    self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                    target:self
                                                                    action:@selector(done:)];
    
    self.filterButton = [[UIBarButtonItem alloc]
                         initWithTitle:@"Filter"
                         style:UIBarButtonItemStylePlain
                         target:self
                         action:@selector(showFilterDialog:)];
    self.filterButton.accessibilityLabel = @"Filter";
    
    NSMutableArray *navButtons = [[NSMutableArray alloc] init];
        
    if (self.selectionMode == LibraryVolumesSelectionModeNone){
        // "read-only mode"
        [[self navigationItem] setLeftBarButtonItem:self.doneButton animated:YES];
        [navButtons addObject:self.refreshButton];
        [navButtons addObject:self.sortButton];
        if (self.filterItems.count) {
            [navButtons addObject:self.filterButton];
            if (self.requestFilter.filter.count) {
                // TODO: set korrekt image for "filtered" state
                self.filterButton.title = @"Filtered!";
            }
        }
    } else {
        [[self navigationItem] setLeftBarButtonItem:self.cancelButton animated:YES];
        [navButtons addObject:self.doneButton];
        [navButtons addObject:self.refreshButton];
        [navButtons addObject:self.sortButton];
        if (self.filterItems.count) {
            [navButtons addObject:self.filterButton];
            if (self.requestFilter.filter.count) {
                // TODO: set korrekt image for "filtered" state
                self.filterButton.title = @"Filtered!";
            }
        }
    }
    
    [[self navigationItem] setRightBarButtonItems:navButtons animated:YES];
}

- (void)initToolBar {
    [super initToolBar];

    CGFloat toolBarWith = 300.0f;
    
    if (Common.isIPad) {
        toolBarWith = 500.0f;
    }
    
    self.toolbarView.frame = CGRectMake(self.toolbarView.frame.origin.x,
                                        self.toolbarView.frame.origin.y,
                                        toolBarWith,
                                        self.toolbarView.frame.size.height);

    UIBarItem *view = [[UIBarButtonItem alloc] initWithCustomView:[self toolbarView]];
    [self setToolbarItems:[NSArray arrayWithObjects:view, nil] animated:YES];
}

- (void)endDialog {
    [[self view] endEditing:YES];
    
    if (self.selectionMode == LibraryVolumesSelectionModeNone){
        // we are presented as modal View (Formsheet)
        [self.parentViewController dismissModalViewControllerAnimated:YES];
    } else {
        // we are presented as part of a property dialog (we had to select LibVols)
        [[self navigationController] popViewControllerAnimated:YES];
    }
}

- (void)cancel:(id)sender {
    [self endDialog];
}

- (void)done:(id)sender {
    if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(LibraryVolumeListViewControllerDelegate)]
        && [self.delegate respondsToSelector:@selector(libraryVolumeListViewController:didFinishWithSelectedLibraryVolumes:)]) {
        [self.delegate libraryVolumeListViewController:self didFinishWithSelectedLibraryVolumes:self.selectedItems];
    }

    [self endDialog];
}

- (void)showFilterDialog:(id)sender {
    // TODO: refactor! Dynamic Data should be loaded if filter is choosen (in the ListFilterController!)
    [SVProgressHUD show];
    [[OperationsStore sharedStore] loadServersWithRequestIdentifier:self andBlock:^(id data, NSError *error) {
        if (!error) {
            [SVProgressHUD dismiss];
            
            NSMutableArray *serverNames = [[NSMutableArray alloc] init];
            for (TsmServer *server in data) {
                [serverNames addObject:server.serverName];
            }
            
            // Server
            NSUInteger index = [self.filterItems indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                if ([obj isKindOfClass:[ListFilterProperty class]]) {
                    ListFilterProperty *prop = obj;
                    if ([prop.name isEqual: kOwnerFilterName]) {
                        *stop = YES;
                        return YES;
                    }
                }
                return NO;
            }];
            
            if (index != NSNotFound) {
                ListFilterProperty *serverFilter = [self.filterItems objectAtIndex:index];
                serverFilter.possibleFilterValues = serverNames;
            }
            
            [self refreshListFilterPropertyValuesFromUserDefault];
            
            ListFilterListViewController *filterController = [[ListFilterListViewController alloc] initWithListFilterProperties:self.filterItems andStyle:UITableViewStyleGrouped];
            filterController.delegate = self;
            
            UINavigationController *navigationController = [[UINavigationController alloc]
                                                            initWithRootViewController:filterController];
            
            [navigationController setModalPresentationStyle:UIModalPresentationCurrentContext];
            [navigationController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
            
            [self presentViewController:navigationController animated:YES completion: nil];
            
        } else {
            [SVProgressHUD dismiss];
            UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
            [alert show];
        }
    }];
}

- (void)preselectItems:(NSMutableArray *)sourceItems withPreselectedLibraryVolumeNames:(NSArray *)preselectedVolumeNames {
    if (_canPreselect) {
        NSInteger maxSelectedItems = [Common maxSelectedItemsForLibraryVolumesSelectionMode:self.selectionMode];
        for (NSString *name in preselectedVolumeNames) {
            // find name in sourceItems
            NSUInteger foundIdx = [sourceItems indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                if ([Common string:name isEqualToString:((LibraryVolume *)obj).volumeName]) {
                    *stop = YES;
                    return YES;
                }
                return NO;
            }];
            
            if (foundIdx != NSNotFound) {
                LibraryVolume *libraryVolume = [sourceItems objectAtIndex:foundIdx];
                // check if count of selected item is ok
                if (self.selectedItems.count < maxSelectedItems
                    && ![self.selectedItems containsObject:libraryVolume]) {
                    // insert in selected items
                    [self.selectedItems addObject:libraryVolume];
                }
            }
        }
    }
}


- (RequestFilter *)requestFilter {
    RequestFilter *result = super.requestFilter;
    
    // add default filter
    NSString *key = @"libraryName";
    if (![result.filter objectForKey:key]) {
        [result.filter setValue:self.currentLibrary.libraryName forKey:key];
    }
    
    return result;
}

- (void)fetchOperationItemsWithBlock:(void (^)(id data))block {
    RequestFilter *filter = [self.requestFilter copy];
    
    // make sure we load all data, if User hits refresh, sorts or filters  after paging
    if (self.reloadCurrentRecordCount) {
        filter.pageIndex = 0;
        filter.pageSize = (self.requestFilter.pageIndex +1) * self.requestFilter.pageSize;
    }
    
    [[OperationsStore sharedStore] loadOperationItemsForServer:self.currentServer
                                          withOperationItemTyp:[self.sourceItemClass operationItemTypeForClass]
                                             withRequestFilter:filter
                                         withRequestIdentifier:self
                                                      andBlock:^(id data, NSUInteger maxRecordCount,  NSUInteger maxFilteredRecordCount, NSError *error) {
      if (!error) {
          if (block) {
              // TODO: think about another possibility without copying the whole fetchOperationItemsWithBlock: function only because of this code line:
              [self preselectItems:data withPreselectedLibraryVolumeNames:_preselectedLibraryVolumeNames];
              // TODO: think about another possibility without copying the whole fetchOperationItemsWithBlock: function only because of this code line:
              
              self.maxRecordCount = maxRecordCount;
              self.maxFilteredRecordCount = maxFilteredRecordCount;
              block(data);
          }
      } else {
          [SVProgressHUD dismiss];
          self.maxRecordCount = 0;
          self.maxFilteredRecordCount = 0;
          UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
              if (block) {
                  block(data);
              }
          }];
          [alert show];
      }
  }];
}

- (void)updateStatusBarItemStatistic {
    NSString *message;
    
    NSString *itemCountString;
    
    if (self.hasMoreDataOnServer) {
        itemCountString = [NSString stringWithFormat:@"%d (%d)", self.sourceItems.count, self.maxRecordCount];
    } else {
        itemCountString = [NSString stringWithFormat:@"%d", self.sourceItems.count];
    }
    
    if (self.selectionMode != LibraryVolumesSelectionModeNone) {
        message = [NSString stringWithFormat:@"%@/%d", itemCountString, self.selectedItems.count];
    } else {
        message = itemCountString;
    }
    
    if (self.filterSummary) {
        message = [message stringByAppendingFormat:@" Filter: %@", [self filterSummary]];
    }
    
    [self setToolbarMessage:message];
}


#pragma mark - SortViewDelegate

- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
    [super sortView:sortView didSelectSortItemAtIndex:index withDirection:sortDirection];
    KeyLabelValue *item = [self.sortItems objectAtIndex:index];
    if (item) {
        [self.sourceItems sortUsingDescriptors:[LibraryVolume sortDescriptorsForKey:[item key] sortDirection:sortDirection]];
        [self.tableView reloadData];
    }
}

- (NSString *)keyPrefixForSavedSortParameters {
    return [NSString stringWithFormat:@"%@%@", NSStringFromClass(self.sourceItemClass), self.currentLibrary.title];
}

- (NSString *)keyPrefixForSavedFilterParameters {
    return [NSString stringWithFormat:@"%@%@", NSStringFromClass(self.sourceItemClass), self.currentLibrary.title];
}


#pragma mark - TableView
- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    // no background changes for "selected" cells
    // unfortunately the "selected" property has a different meaning in iOS, so we had to workarround this :(
    if (cell.tag == 815) {
        [cell.backgroundView setBackgroundColor:[[UTThemeManager sharedTheme] selectedCellBackgroundColor]];
        return;
    }

    if (self.noResults) {
        [cell setBackgroundColor:[[UTThemeManager sharedTheme] cellBackgroundColor]];
    } else {
// In case, we decide, alternating colors!
//            if (indexPath.row % 2 == 0) {
//                [cell.backgroundView setBackgroundColor:[[UTThemeManager sharedTheme] alternateCellBackgroundColor]];
//            } else {
//                [cell.backgroundView setBackgroundColor:[[UTThemeManager sharedTheme] cellBackgroundColor]];
//            }
        }
    
}

- (void)deselectAll:(id)sender {
    _canPreselect = NO;
    [super deselectAll:sender];
}

- (void)selectAll:(id)sender {
     _canPreselect = NO;
    [super selectAll:sender];
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UIView *headerView;

        headerView = [UTThemeManager tableView:self.tableView viewForHeaderWithSectionTitle:[self tableView:tableView titleForHeaderInSection:section]];
        
        DefaultButton *button = [DefaultButton buttonWithType:UIButtonTypeCustom];
        
        SEL selector = nil;
        
        // only in "multi-select" mode VOLList we could "select all"
        BOOL multiSelectionEnabled = (self.selectionMode == LibraryVolumesSelectionModeVOLList) && (self.sourceItems.count > 0);
        
        // attention: we could (in this case) have selected items AND no sourceItems (because of per-selection mode!),
        // so we have to check both cases
        BOOL canDeselect = multiSelectionEnabled && self.selectedItems.count;
        BOOL canSelect = multiSelectionEnabled && !self.selectedItems.count;
        
        // select / deselect all
        if (canSelect) {
            selector = @selector(selectAll:);
            [[UTThemeManager sharedTheme]setImagesForSelectAllButton:button];
        } else  if (canDeselect) {
            selector = @selector(deselectAll:);
            [[UTThemeManager sharedTheme]setImagesForDeselectAllButton:button];
        }

        if (selector) {
            // re-adjust size
            [button sizeToFit];
            CGFloat rightButtonMargin = 10.0f;
            if (Common.isIPad) {
                rightButtonMargin = 30.0f;
            }

            CGFloat positionFromRight = (headerView.frame.size.width - rightButtonMargin - button.frame.size.width);
            button.frame = CGRectMake(positionFromRight, 0, button.frame.size.width, button.frame.size.height);
            [button addTarget:self action:selector forControlEvents:UIControlEventTouchUpInside];
            [headerView addSubview:button];
        }
    return headerView;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return self.currentLibrary.title;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *messageCell = [self handleMessageCell];
    if (messageCell) {
        return messageCell;
    }
    
    UITableViewCell *loadMoreCell = [self handleLoadMoreCellWithIndexPath:indexPath];
    if (loadMoreCell) {
        return loadMoreCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    // little style changes, because this list shows in a popup, so style is little less...
    cell.simpleCellStyle = YES;
    cell.delegate = self;
    
    LibraryVolume *libraryVolume = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = libraryVolume.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:libraryVolume staticValue:nil];
    
    [[cell headlineLabel]setText:[libraryVolume volumeName]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:[libraryVolume status], [libraryVolume owner], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:[NSString stringWithFormat:@"Home Element:%d", [libraryVolume homeElement]], [libraryVolume lastUse], nil];
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:libraryVolume]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];    
        [self deselectCell:cell];
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if ([self handleLoadMoreActionWithIndexPath:indexPath]) {
        return;
    }
    
    NSInteger maxSelectedItems = [Common maxSelectedItemsForLibraryVolumesSelectionMode:self.selectionMode];
    if (maxSelectedItems == 0) {
        [tableView deselectRowAtIndexPath:indexPath animated:NO]; 
        return;
    }
    
    [self selectTableViewCellForCurrentItem:[[self sourceItems] objectAtIndex:indexPath.row] 
                    forMaxiumSelectionCount:maxSelectedItems 
                                atIndexPath:indexPath];
    
    // preselection ends
    _canPreselect = NO;
    
    // Update status bar
    [self updateStatusBarItemStatistic];
    
}

- (void)dealloc {
    self.delegate = nil;
}

@end