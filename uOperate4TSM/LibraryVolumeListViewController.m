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
#import "LibVolSearchBar.h"
#import "Server.h"

#define kAll NSLocalizedString(@"all", @"Filter key for eg. LibVol Search")
#define kPickerRect CGRectMake(0, self.view.frame.size.height - 184.0f, self.view.frame.size.width, 184.0f)
#define kEmptyResult @"EmptyResult"

@implementation LibraryVolumeListViewController
@synthesize currentLibrary = _currentLibrary;
@synthesize libVolSearchBar = _libVolSearchBar;
@synthesize selectionMode = _selectionMode;

- (id)initWithLibrary:(Library *)library selectionMode:(LibraryVolumesSelectionMode)selectionMode andPreSelectedLibraryVolumes:(NSArray *)preselectedLibraryVolumes {
    self = [super init];
    if (self) {
        self.currentLibrary = library;
        [self setTitle:@"Library Volumes"];
        self.sortItems = [LibraryVolume entitySortColumnTitles];
        [[self sortView] setSortItems:self.sortItems];
        
        _filteredLibVolList = [[NSMutableArray alloc] init];
        _selectionMode = selectionMode;
        if (selectionMode != LibraryVolumesSelectionModeNone) {
            // Preselection??
        }
    }
    return self;    
}

// TBD!! Search, sort / filter??
//- (void)initNavigationBar {}

//- (void)initToolBar {}

#pragma mark - SortViewDelegate

- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
    XLog(@"Sort with %d %@", index, sortDirection);
    if (!sortDirection) {
        sortDirection = SortDirectionAscending;
    }
    
    KeyLabelValue *item = [self.sortItems objectAtIndex:index];
    if (item) {
        XLog(@"Found: %@, sort by %@", [item label], [item key]);
        [self.sourceItems sortUsingDescriptors:[LibraryVolume sortDescriptorsForKey:[item key] sortDirection:sortDirection]];
        [self.tableView reloadData];
    }       
}

- (NSString *)keyPrefixForSavedSortParameters {
    return @"LibraryVolume";
}

- (NSMutableArray *)fetchOperationItems {
    return [_filteredLibVolList mutableCopy];
}

#pragma mark - LibVolSearchBarDelegate

- (void)libVolSearchBar:(LibVolSearchBar *)libvolSearchBar searchButtonClicked:(id)sender {

    XLog(@"_selectedServer.serverName = %@", _selectedServer.serverName);
    XLog(@"_selectedStatus = %@", _selectedStatus);
    XLog(@"_volumeNameSearchText = %@", _volumeNameSearchText);
    
    if (!_libVolList) {
        _libVolList = [[OperationsStore sharedStore]fetchLibraryVolumesForLibrary:self.currentLibrary];
    }
        
    _filteredLibVolList = [[OperationsStore sharedStore] filterLibraryVolumes:_libVolList withStatus:_selectedStatus owner:_selectedServer.serverName andVolumeName:_volumeNameSearchText];

    [self refreshData:nil];
}

- (void)libVolSearchBar:(LibVolSearchBar *)libvolSearchBar volumeSearchFieldDidEndEditing:(UITextField *)textField {
    XLog();
    _volumeNameSearchText = textField.text;
}

- (void)libVolSearchBar:(LibVolSearchBar *)libvolSearchBar statusSelectionButtonClicked:(id)sender {
    XLog();    
    if (!_statusPicker) {
        _statusPicker = [[UIPickerView alloc] initWithFrame:kPickerRect];
        _statusPicker.delegate = self;
        _statusPicker.dataSource = self;
        _statusPicker.showsSelectionIndicator = YES;
        [self.view addSubview:_statusPicker];
    }
    
    if (!_statusList) {
       _statusList = [[NSArray alloc] initWithObjects:@"private",@"scratch", nil];
    }
    
    _statusPicker.hidden = NO;
    _serverPicker.hidden = YES;
}


- (void)libVolSearchBar:(LibVolSearchBar *)libvolSearchBar serverSelectionButtonClicked:(id)sender {
    XLog();
    if (!_serverPicker) {
        _serverPicker = [[UIPickerView alloc] initWithFrame:kPickerRect];
        _serverPicker.delegate = self;
        _serverPicker.dataSource = self;
        _serverPicker.showsSelectionIndicator = YES;
        [self.view addSubview:_serverPicker];
    }
    
    if (!_serverSelectionList) {
        _serverSourceList = [[OperationsStore sharedStore] fetchServerList];
        _serverSelectionList = [[NSMutableArray alloc] init];
        for (Server *server in _serverSourceList) {
            [_serverSelectionList addObject:server.title];
        }
    }
    
    _statusPicker.hidden = YES;
    _serverPicker.hidden = NO;
}

#pragma mark - UIPickerViewDelegate

// TBD!!!
- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component {
    XLog();
    // attention = row 0 is "All"
    if (pickerView == _statusPicker) {
        NSString *btnText = @"Status";
        if (row == 0) {
            _selectedStatus = nil;
            self.libVolSearchBar.statusSelectButton.titleLabel.text = [btnText stringByAppendingFormat:@" > %@", kAll];
        } else {
            _selectedStatus = [_statusList objectAtIndex:row -1];           
           self.libVolSearchBar.statusSelectButton.titleLabel.text = [btnText stringByAppendingFormat:@" > %@", _selectedStatus];
        }
    } else if (pickerView == _serverPicker) {
        NSString *btnText = @"Owner";
        if (row == 0) {
            _selectedServer = nil;
            self.libVolSearchBar.serverSelectButton.titleLabel.text = [btnText stringByAppendingFormat:@" > %@", kAll];
        } else {
            _selectedServer = [_serverSourceList objectAtIndex:row -1];    
            self.libVolSearchBar.serverSelectButton.titleLabel.text = [btnText stringByAppendingFormat:@" > %@", _selectedServer.title];
        }
    }
    pickerView.hidden = YES;
}

- (NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component {
    if (row == 0) {
        return kAll;
    }
    
    NSString *result;
    if (pickerView == _statusPicker) {
        result =  [_statusList objectAtIndex:row -1];
    } else if (pickerView == _serverPicker) {
        result =  [_serverSelectionList objectAtIndex:row -1];
    }
    
    return result;
}

#pragma mark - UIPickerViewDataSource

// returns the number of 'columns' to display.
- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView {
    return 1;
}

// returns the # of rows in each component..
- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component {
    NSInteger result = 0;
    
    if (pickerView == _statusPicker) {
        result = _statusList.count;
    } else if (pickerView == _serverPicker) {
        result =  _serverSelectionList.count;
    }
    
    // first row is "all"!
    return result + 1;
}

#pragma mark - TableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger count = [[self sourceItems] count];
    
    if (count == 0) {
        count = 1;
        _hasNoResults = YES;
    } else {
        _hasNoResults = NO;
    }

    return count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (_hasNoResults) {
        UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:kEmptyResult];
        if (!cell) {
            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:kEmptyResult];
            cell.textLabel.text = NSLocalizedString(@"nothing found", @"in tablecell");
        }
        return cell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    [cell setHideProcessIndicatorButton:YES]; 
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    LibraryVolume *libraryVolume = [[self sourceItems] objectAtIndex:[indexPath row]];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:[libraryVolume libraryName], [libraryVolume volumeName], nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:[libraryVolume status], [libraryVolume owner], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:[NSString stringWithFormat:@"Home Element:%d", [libraryVolume homeElement]], [libraryVolume lastUse], nil];
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:libraryVolume]) {
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];    
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];    
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (_hasNoResults) {
        [tableView deselectRowAtIndexPath:indexPath animated:NO]; 
        return;
    }
    
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    
    NSInteger maxSelectedItems = 0;
    switch (self.selectionMode) {
        case LibraryVolumesSelectionModeVOLList:{
            // 2-n
            maxSelectedItems = self.sortItems.count;
            break;
        }
        case LibraryVolumesSelectionModeVOLRange :{
            // 1,2
            maxSelectedItems = 2;
            break;
        }
        case LibraryVolumesSelectionModeVolumeName :{
            // 1
            maxSelectedItems = 1;
            break;
        }
        default:
            maxSelectedItems = 0;
            break;
    }
    
    XLog(@"Selectionmode %d, maxselectedItems %d", self.selectionMode, maxSelectedItems);
    
    if (maxSelectedItems == 0) {
        [tableView deselectRowAtIndexPath:indexPath animated:NO]; 
        return;
    }
    
    LibraryVolume *selectedLibraryVolume = [[self sourceItems] objectAtIndex:indexPath.row];
    
    // uncheck handling
    if ([[self selectedItems] indexOfObject:selectedLibraryVolume] < [[self selectedItems] count]) {
        [[self selectedItems] removeObject:selectedLibraryVolume];
        [self deselectCell:[self.tableView cellForRowAtIndexPath:indexPath]];
        [self.tableView deselectRowAtIndexPath:indexPath animated:YES];
        return;
    }
    
    if (maxSelectedItems == self.selectedItems.count) {
        [tableView deselectRowAtIndexPath:indexPath animated:NO]; 
        return;
    }
    
    if ([cell accessoryType] == UITableViewCellAccessoryCheckmark) {
        [[self selectedItems] removeObject:selectedLibraryVolume];
        [cell setAccessoryType:UITableViewCellAccessoryNone];
    } else {
        [[self selectedItems] addObject:selectedLibraryVolume];
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    }
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
}


- (void)loadView {
    [super loadView];
    
    self.libVolSearchBar = [[LibVolSearchBar alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, libVolSearachBarHeight)];
    self.libVolSearchBar.backgroundColor = [UIColor whiteColor];
    self.libVolSearchBar.delegate = self;
    
    [[self view] addSubview:self.libVolSearchBar];
    
    CGFloat shrinkValue = self.libVolSearchBar.frame.size.height;
    self.tableView.frame = CGRectMake(0, shrinkValue, self.tableView.frame.size.width, self.tableView.frame.size.height - shrinkValue);
}

@end
