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

@implementation LibraryVolumeListViewController
@synthesize currentLibrary = _currentLibrary;
@synthesize libVolSearchBar = _libVolSearchBar;

- (id)initWithLibrary:(Library *)library {
    self = [super init];
    if (self) {
        self.currentLibrary = library;
        [self setTitle:@"Library Volumes"];
        self.sortItems = [LibraryVolume entitySortColumnTitles];
        [[self sortView] setSortItems:self.sortItems];
    }
    return self;    
}

// TBD!! Search, sort / filter??
- (void)initNavigationBar {}

- (void)initToolBar {}

#pragma mark - SortViewDelegate

- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
    // XLog(@"Sort witdh %d %@", index, sortDirection);
    
    KeyLabelValue *item = [self.sortItems objectAtIndex:index];
    if (item) {
        //  XLog(@"Found: %@, sort by %@", [item label], [item key]);
        [[self sourceItems] sortUsingDescriptors:[LibraryVolume sortDescriptorsForKey:[item key] sortDirection:sortDirection]];
        [[self tableView] reloadData];
    }       
}

- (NSString *)keyPrefixForSavedSortParameters {
    return @"LibraryVolume";
}

- (NSMutableArray *)fetchOperationItems {
    return [[OperationsStore sharedStore]fetchLibraryVolumesForLibrary:self.currentLibrary];
}

#pragma mark - TableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [[self sourceItems] count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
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
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    
    // TBD no Multi select (?)
    
    LibraryVolume *selectedLibraryVolume = [[self sourceItems] objectAtIndex:indexPath.row];
    
    if ([cell accessoryType] == UITableViewCellAccessoryCheckmark) {
        [[self selectedItems] removeObject:selectedLibraryVolume];
        [cell setAccessoryType:UITableViewCellAccessoryNone];
    }else {
        [[self selectedItems] addObject:selectedLibraryVolume];
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    }
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
}


- (void)loadView {
    [super loadView];
    
    self.libVolSearchBar = [[LibVolSearchBar alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, libVolSearachBarHeight)];
    self.libVolSearchBar.backgroundColor = [UIColor greenColor];
    
    [[self view] addSubview:self.libVolSearchBar];
    
    CGFloat shrinkValue = self.libVolSearchBar.frame.size.height;
    self.tableView.frame = CGRectMake(0, shrinkValue, self.tableView.frame.size.width, self.tableView.frame.size.height - shrinkValue);
}

@end
