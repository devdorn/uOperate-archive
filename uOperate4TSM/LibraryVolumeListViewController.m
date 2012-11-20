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
#import "Server.h"
#import "Library.h"
#import "ListFilterProperty.h"
#import "SettingsStoreUserDefaults.h"
#import "BaseCell.h"
#import "DefaultButton.h"

#import "SVProgressHUD.h"

#define kEmptyResult @"EmptyResult"
#define kOwnerFilterName @"owner"
#define kOwnerFilterTitle @"Owner"

@implementation LibraryVolumeListViewController

- (id)initWithOperationItem:(OperationItem *)operationItem {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        // we are only shown in the context of a Library, therefore we are shown in a popUp an ther, we have
        // a simpler table layout. So reset the baseclass stuff
        self.tableView.separatorColor = [[UTThemeManager sharedTheme]tableBackgroundColor];
        self.tableView.backgroundColor = [[UTThemeManager sharedTheme]tableBackgroundColor];

        self.currentLibrary = (Library*) operationItem;
        self.title = [Common localizedString:@"Library Volumes" withLocalisationPrefix:@"LibraryVolumeListViewController"];
        self.sortItems = [LibraryVolume entitySortColumnTitles];
        [[self sortView] setSortItems:self.sortItems];
        
        self.selectionMode = LibraryVolumesSelectionModeNone;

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
    
    self.sortButton = [[UIBarButtonItem alloc]
                       initWithTitle:@"Sort" style:UIBarButtonItemStylePlain
                       target:self
                       action:@selector(toggleSortBar:)];
    
    self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                    target:self
                                                                    action:@selector(done:)];
    
    if (self.selectionMode == LibraryVolumesSelectionModeNone){
        // "read-only mode"
        [[self navigationItem] setLeftBarButtonItem:self.doneButton animated:YES];
        [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:
                                                       self.refreshButton,
                                                       self.sortButton,
                                                       nil]
                                             animated:YES];
    } else {
        [[self navigationItem] setLeftBarButtonItem:self.cancelButton animated:YES];
        [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:
                                                       self.doneButton,
                                                       self.refreshButton,
                                                       self.sortButton,
                                                       nil]
                                             animated:YES];

    }
}

- (void)initToolBar {
    [super initToolBar];
    // TODO: How to get the maximum width for the toolbarview, if every reachable view has not the right
    // frame rect at this point of time?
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

- (void)preselectItems:(NSMutableArray *)sourceItems withPreselectedLibraryVolumeNames:(NSArray *)preselectedVolumeNames {
    if (_canPreselect) {
        NSInteger maxSelectedItems = [Common maxSelectedItemsForLibraryVolumesSelectionMode:self.selectionMode];
        for (NSString *name in preselectedVolumeNames) {
            // find name in sourceItems
            NSUInteger foundIdx = [sourceItems indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                if ([name  isEqualToString:((LibraryVolume *)obj).volumeName]) {
                    *stop = YES;
                    return YES;
                }
                return NO;
            }];
            
            if (foundIdx < [sourceItems count]) {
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

- (void)fetchOperationItemsWithBlock:(void (^)(id data))block {
    // DUMMY > Old version!!
//    block([self fetchOperationItems]);
//    return;
    
    // base class usually calls the HUD, but in this case, we ant to do it.
    [SVProgressHUD dismiss];
    
    NSDictionary *dict = [ListFilterProperty dictionaryForListFilterPropertiesWithValues:self.listFilterProperties];

    // TODO: DUMMY, must be filtered by server

    // only load all data, if the filter dictionary contains values or we explicit request all data
    if (dict.count || _allData) {
           [[OperationsStore sharedStore] loadLibraryVolumesForLibrary:self.currentLibrary
                                            withRequestIdentifier:self
                                                         andBlock:^(id data, NSError *error) {
            NSMutableArray *filteredLibVolList = [[NSMutableArray alloc] init];
                if (!error) {
                     if (_allData) {
                         filteredLibVolList = [[OperationsStore sharedStore] filterLibraryVolumes:data withDictionary:nil];
                         //_allData = NO;
                     } else {
                         filteredLibVolList = [[OperationsStore sharedStore] filterLibraryVolumes:data withDictionary:dict];
                     }
                
                    [self preselectItems:filteredLibVolList withPreselectedLibraryVolumeNames:_preselectedLibraryVolumeNames];

                    if (block) {
                         block(filteredLibVolList);
                     }
                 } else {
                     [SVProgressHUD dismiss];
                     UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
                         if (block) {
                             block(nil);
                         }
                     }];
                     [alert show];
                 }
             }];
    } else {
      // just update the table and statistic
        [self.tableView reloadData];
        [self updateStatusBarItemStatistic];
    }
}


//- (NSMutableArray *)fetchOperationItems {
//    NSDictionary *dict = [ListFilterProperty dictionaryForListFilterPropertiesWithValues:self.listFilterProperties];
//    // TODO: DUMMY, must be filtered by server
//    
//    NSMutableArray * _libVolList;
//    NSMutableArray * _filteredLibVolList;
//    
//    // only load all data, if the filter dictionary contains valus or we explicit request all data
//    if (dict.count || _allData) {
//        if (!_libVolList) {
//            _libVolList = [[OperationsStore sharedStore] fetchLibraryVolumesForLibrary:self.currentLibrary];
//        }
//    }
//    
//    if (_allData) {
//        _filteredLibVolList = [[OperationsStore sharedStore] filterLibraryVolumes:_libVolList withDictionary:nil];
//        _allData = NO;
//    } else {
//        _filteredLibVolList = [[OperationsStore sharedStore] filterLibraryVolumes:_libVolList withDictionary:dict];
//    }
//    
//    [self preselectItems:_filteredLibVolList withPreselectedLibraryVolumeNames:_preselectedLibraryVolumeNames];
//    
//    return _filteredLibVolList;
//}


- (void)updateStatusBarItemStatistic {
    NSString *message;;
    
    if (self.selectionMode == LibraryVolumesSelectionModeNone) {
        message = [NSString stringWithFormat:@"%d", self.sourceItems.count];
    } else {
        message = [NSString stringWithFormat:@"%d/%d", self.sourceItems.count, self.selectedItems.count];
    }

    if ([self filterSummary]) {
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
    return [NSString stringWithFormat:@"%@%@",@"LibraryVolumesListSort", self.currentLibrary.title];
}

#pragma mark -

- (NSMutableArray *)listFilterProperties {
    if (!_listFilterProperties) {
        _listFilterProperties = [[NSMutableArray alloc] init];
        
        // VolumeName
        ListFilterProperty *volumeFilter = [[ListFilterProperty alloc] initWithName:@"volumeName" filterValue:nil andPossibleFilterValues:nil];
        volumeFilter.title = @"Volume Name";
        volumeFilter.filterValueInputInformation = volumeFilter.title;
        [_listFilterProperties addObject:volumeFilter];
        
        // Status 
        ListFilterProperty *statusFilter = [[ListFilterProperty alloc] initWithName:@"status" filterValue:nil andPossibleFilterValues:[[NSMutableArray alloc] initWithObjects:@"private",@"scratch", nil]];
        statusFilter.title = @"Status";
        
        [_listFilterProperties addObject:statusFilter];
        
        // Server
        // Values are requested if when FilterDialog opened
        ListFilterProperty *serverFilter = [[ListFilterProperty alloc] initWithName:kOwnerFilterName filterValue:nil];
        serverFilter.title = kOwnerFilterTitle;
        [_listFilterProperties addObject:serverFilter];
        
        [self refreshListFilterPropertyValuesForListFilterProperties:_listFilterProperties];
    }
    
    return _listFilterProperties;
}

- (NSString *)filterSummary {
    NSString *filterSummary;
    NSMutableArray *helperArray = [[NSMutableArray alloc] init];
    for (ListFilterProperty *listFilterProperty in [self listFilterProperties]) {
        if (listFilterProperty.filterValue) {
            [helperArray addObject:[NSString stringWithFormat:@"%@=%@", listFilterProperty.title, listFilterProperty.filterValue]];
        }
    }
    if ([helperArray count]) {
        filterSummary = [helperArray componentsJoinedByString:@", "];
    }

    return filterSummary;
}

- (NSString *)keyForUserDefaults {
    return [NSString stringWithFormat:@"%@%@",@"LibraryVolumesListListFilterProperties", self.currentLibrary.title];
}

- (void)saveListFilterPropertiesAsUserDefault {
    NSData *myEncodedObject = [NSKeyedArchiver archivedDataWithRootObject:self.listFilterProperties];
    [[SettingsStoreUserDefaults sharedStore]
     setObject:myEncodedObject forKey:[self keyForUserDefaults]];
}

- (void)refreshListFilterPropertyValuesForListFilterProperties:(NSMutableArray *)listFilterProperties {
    NSMutableArray *savedFilter = [[NSMutableArray alloc] init];
    
    NSData *myEncodedObject = [[SettingsStoreUserDefaults sharedStore]
                               objectForKey:[self keyForUserDefaults]];
    if (myEncodedObject && [myEncodedObject isKindOfClass:[NSData class]]) {
        id unarchived = [NSKeyedUnarchiver unarchiveObjectWithData: myEncodedObject];
        if ([unarchived isKindOfClass:[NSMutableArray class]]) {
            savedFilter = (NSMutableArray *) unarchived;
        }
    }

    for (ListFilterProperty *savedFilterProperty in savedFilter) {
        NSUInteger foundIdx = [listFilterProperties indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
            if ([savedFilterProperty  isEqual:obj]) {
                *stop = YES;
                return YES;
            }
            return NO;
        }];
        
        if (foundIdx < [listFilterProperties count]) {
            ListFilterProperty *filterProperty = [listFilterProperties objectAtIndex:foundIdx];
            if (!filterProperty.filterValue) {
                filterProperty.filterValue = savedFilterProperty.filterValue;
            }
        }
    }
}

#pragma mark - ListFilterListViewControllerDelegate

- (void)listFilterListViewController:(ListFilterListViewController *)listFilterListViewController
                       doneFiltering:(BOOL)done {
    if (done) {
        // save filter
        [self saveListFilterPropertiesAsUserDefault];
        // deselect all
        [self deselectAll:nil];
        _allData = NO;
    }
    [self dismissModalViewControllerAnimated:YES];
}

#pragma mark - TableView
- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    // no background changes for "selected" cells
    // unfortunately the "selected" property has a different meaning in iOS, so we had to workarround this :(
    if (indexPath.section == 1) {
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
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        return DEFAULT_TABLEVIEW_CELL_HEIGHT;
    } else {
        return OperationItemCellHeight;  
    }
}

- (void)deselectAll:(id)sender {
    [self.selectedItems removeAllObjects];
    _canPreselect = NO;
    [self refreshData];
}

- (void)selectAll:(id)sender {
    [self.selectedItems removeAllObjects];
    [self.selectedItems addObjectsFromArray:self.sourceItems];
    _canPreselect = NO;
    [self refreshData];
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UIView *headerView;

    if (section == 1) {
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
    } else {
        headerView = [UTThemeManager tableView:self.tableView viewForHeaderWithSectionTitle:[self tableView:tableView titleForHeaderInSection:section]];
    }
    
    return headerView;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    NSString *result = @"";
    if (section == 0) {
        result = @"Filter Volumes";
    } else {
        result = self.currentLibrary.title;
    }
    return result;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 2;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger count = 0;
    
    if (section == 0) {
        count = 1;
    } else {
        count = [super tableView:tableView numberOfRowsInSection:section];
        // super call disables selection, but in this case, we need to select the empty cell
        self.tableView.allowsSelection = YES;
    }
    return count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        static NSString *filterCellIdentifier = @"FilterCell";
        BaseCell *cell = [tableView dequeueReusableCellWithIdentifier:filterCellIdentifier];
        if (!cell) {
            cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:filterCellIdentifier];
        }

        cell.textLabel.text = @"Filter";
        cell.detailTextLabel.text = ([self filterSummary]) ?: NOTSET_STRING;
        return cell;
    }

    if (self.hasNoResults) {
        BaseCell *cell = self.emptyResultCell;
        
        // no results and no filter. User has the option to tap for all data
        if (![self filterSummary]) {
            cell.textLabel.text = [Common localizedStringWithLocalisationPrefix:@"LibraryVolumeListViewController.emptyResultCell.textLabel.text.1"];
        } else {
            cell.textLabel.text = [Common localizedStringWithLocalisationPrefix:@"LibraryVolumeListViewController.emptyResultCell.textLabel.text.2"];
        }
        return cell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    // little style changes, because this list shows in a popup, so style is little less..
    cell.simpleCellStyle = YES;
    cell.delegate = self;
    
    LibraryVolume *libraryVolume = [[self sourceItems] objectAtIndex:[indexPath row]];
    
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
    if (indexPath.section == 0) {
        
        // TODO Serverlist!!!
        // do it only, if requested?
        [SVProgressHUD show];
        [[OperationsStore sharedStore] loadServersWithRequestIdentifier:self andBlock:^(id data, NSError *error) {
            if (!error) {
                [SVProgressHUD dismiss];
                
                NSMutableArray *serverNames = [[NSMutableArray alloc] init];
                for (Server *server in data) {
                    [serverNames addObject:server.serverName];
                }
                
                // Server
                NSUInteger index = [self.listFilterProperties indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                    if ([obj isKindOfClass:[ListFilterProperty class]]) {
                        ListFilterProperty *prop = obj;
                        if (prop.name == kOwnerFilterName) {
                            *stop = YES;
                            return YES;
                        }
                    }
                    return NO;
                }];
                
                if (index < self.listFilterProperties.count) {
                    ListFilterProperty *serverFilter = [self.listFilterProperties objectAtIndex:index];
                    serverFilter.possibleFilterValues = serverNames;
                }

                [self refreshListFilterPropertyValuesForListFilterProperties:self.listFilterProperties];
                
                ListFilterListViewController *filterController = [[ListFilterListViewController alloc] initWithListFilterProperties:self.listFilterProperties andStyle:UITableViewStyleGrouped];
                filterController.delegate = self;
                
                UINavigationController *navigationController = [[UINavigationController alloc]
                                                                initWithRootViewController:filterController];
                
                [navigationController setModalPresentationStyle:UIModalPresentationCurrentContext];
                [navigationController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
                
                [self presentViewController:navigationController animated:YES completion: nil];
                
                [tableView deselectRowAtIndexPath:indexPath animated:NO];
                
            } else {
                [SVProgressHUD dismiss];
                [tableView deselectRowAtIndexPath:indexPath animated:NO];
                
                UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
                    //?
                }];
                [alert show];
            }
        }];
    } else {
        if (self.hasNoResults) {
            // no results and no filter. User has the option to tap for all data
            if (![self filterSummary]) {
                _allData = YES;
                [self refreshData];
                [tableView deselectRowAtIndexPath:indexPath animated:NO];
            } else {
                [tableView deselectRowAtIndexPath:indexPath animated:NO];
            }
            
            return;
        }
        
        NSInteger maxSelectedItems = [Common maxSelectedItemsForLibraryVolumesSelectionMode:self.selectionMode];
        if (maxSelectedItems == 0) {
            [tableView deselectRowAtIndexPath:indexPath animated:NO]; 
            return;
        }
        
        LibraryVolume *selectedLibraryVolume = [[self sourceItems] objectAtIndex:indexPath.row];
        [self selectTableViewCellForCurrentItem:selectedLibraryVolume 
                        forMaxiumSelectionCount:maxSelectedItems 
                                    atIndexPath:indexPath];
        
        // preselection ends
        _canPreselect = NO;
        
        // Update status bar
        [self updateStatusBarItemStatistic];
    }
}

- (void)dealloc {
    self.delegate = nil;
}

@end