//
//  BaseOperationsUITableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItemListViewController.h"
#import "SortView.h"
#import "KeyLabelValue.h"
#import "OperationItemDetailViewController.h"
#import "ServerActivitiesQuickInfoViewController.h"
#import "OperationItemAction.h"
#import "CustomActionPopUpController.h"
#import "SettingsStoreUserDefaults.h"
#import "BaseCell.h"
#import "ButtonTableViewController.h"
#import "ActionsTableViewController.h"
#import "PopoverBackgroundView.h"
#import "ActionCommand.h"
#import "Capability.h"
#import "ExecutionResultViewController.h"

#define ERROR_STRING @"'%@' must be implemented in subclasses of OperationsViewController."

#define kLastFilterKey @"LastFilterKey"
#define kLastKeyLabelValueKey @"LastKeyLabelValueKey"
#define kLastSortDirection @"LastSortDirection"

@interface BaseOperationItemListViewController () {
    UITableViewStyle _style;
    UIView *_headerView;
    UILabel *_lastRefreshLabel;
    UIActionSheet *_actionSheet;
    BOOL _userRefresh;
    BOOL _isInit;
    NSMutableArray *_unfilteredData;
}
@end

@implementation BaseOperationItemListViewController

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super init];
    if (self) {
        _style = style;
        self.selectedItems = [NSMutableArray array];
    }
    return self;
}

- (id)init {
    return [self initWithStyle:UITableViewStylePlain];
}

- (void)initSortView {
    [self restoreSavedSort];
    
    self.sortView = [[SortView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 44.0)];
    self.sortView.delegate = self;
    self.sortView.currenItemIndex = self.currenSortItemIndex;
    self.sortView.currentSortDirection = self.currentSortDirection;
    [[self view] addSubview:[self sortView]];
}

- (void)initNavigationBar {
    self.refreshButton = [[UIBarButtonItem alloc]
                          initWithImage:[[UTThemeManager sharedTheme]refreshBarButtonImageForState:UIControlStateNormal]
                          style:UIBarButtonItemStylePlain
                          target:self
                          action:@selector(refreshData:)];
    self.refreshButton.accessibilityLabel = @"Refresh";
    
//    self.actionLogButton = [[UIBarButtonItem alloc]
//                          initWithImage:[[UTThemeManager sharedTheme]processLogBarButtonImageForState:UIControlStateNormal]
//                          style:UIBarButtonItemStylePlain
//                          target:self
//                          action:@selector(showServerActivitiesInfo:event:)];
//    self.actionLogButton.accessibilityLabel = @"Action log";

    self.sortButton = [[UIBarButtonItem alloc]
                            initWithImage:[[UTThemeManager sharedTheme]sortBarButtonImageForState:UIControlStateNormal]
                            style:UIBarButtonItemStylePlain
                            target:self
                       action:@selector(toggleSortBar:)];
    self.sortButton.accessibilityLabel = @"Sort";
    
    
    self.filterButton = [[UIBarButtonItem alloc]
                         initWithImage:[[UTThemeManager sharedTheme]filterBarButtonImageForState:UIControlStateNormal]
                         style:UIBarButtonItemStylePlain
                         target:self
                         action:@selector(showFilterDialog:)];
    self.filterButton.accessibilityLabel = @"Filter";
    
    NSMutableArray *navButtons = [[NSMutableArray alloc] init];
    [navButtons addObject:self.refreshButton];

    if (self.sortItems.count) {
        [navButtons addObject:self.sortButton];
    }
    
    if (self.filterItems.count) {
        [navButtons addObject:self.filterButton];
        [self handleFilterButtonDisplay];
    }
    
//    [navButtons addObject:self.actionLogButton];
    
    [[self navigationItem] setRightBarButtonItems:navButtons animated:YES];
}

- (void)initToolBar {
    // action Button
    self.actionButton = [[UTThemeManager sharedTheme]actionBarButtonWithTarget:self action:@selector(chooseAction:event:)];

    self.actionButton.accessibilityLabel = @"Action";
    
    [self enableActionButton:NO];
    
    [self setToolbarView:[[UIView alloc] initWithFrame:CGRectMake(0, 10, self.tableView.frame.size.width, 20)]];
    [[self toolbarView] setAutoresizingMask:UIViewAutoresizingFlexibleWidth];
    [[self toolbarView] setBackgroundColor:[UIColor clearColor]];
    
    // label for Center view
    [self setToolbarViewLabel: [[UILabel alloc] initWithFrame:CGRectMake(0, 0,[self toolbarView].frame.size.width, 
                                                                         [self toolbarView].frame.size.height)]];
    [[self toolbarViewLabel] setBackgroundColor:[UIColor clearColor]];
    [[self toolbarViewLabel] setFont:[[UTThemeManager sharedTheme]toolBarFont]];
    [[self toolbarViewLabel] setAutoresizingMask:UIViewAutoresizingFlexibleWidth];
    
    [[self toolbarViewLabel] setTextColor: [[UTThemeManager sharedTheme]toolBarTextColor]];
    [[self toolbarView] addSubview:[self toolbarViewLabel]];
    
    UIBarButtonItem *spacer = [[UIBarButtonItem alloc] 
                                initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace
                                target:nil 
                                action:nil];
    
    UIBarItem *view = [[UIBarButtonItem alloc] initWithCustomView:[self toolbarView]];
    
    [self setToolbarItems:[NSArray arrayWithObjects:view, spacer, [self actionButton], nil] animated:YES];
}


- (NSString *)keyForLastRefreshDate {
    NSString *key = [NSString stringWithFormat:@"OperationItems_%@", [self class]];
    return key;
}

- (NSDate *)lastRefreshDate {
    return [[SettingsStoreUserDefaults sharedStore]
     objectForKey:self.keyForLastRefreshDate];
}

- (void)setLastRefreshDate:(NSDate *)refreshDate {
    [[SettingsStoreUserDefaults sharedStore]
     setObject:refreshDate forKey:self.keyForLastRefreshDate];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (void)setParentOperationItem:(BaseOperationItem *)parentOperationItem {
    if (parentOperationItem) {
        self.title = [self.title stringByAppendingFormat:@" (%@)", parentOperationItem.title];
    }
}

- (NSString *)formattedLastRefreshDate {
    NSString *result = @"";
    
    [NSDateFormatter setDefaultFormatterBehavior:NSDateFormatterBehaviorDefault];
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateStyle:NSDateFormatterShortStyle];
    [dateFormatter setTimeStyle:NSDateFormatterLongStyle];

    NSDate *date = self.lastRefreshDate;
    if (date) {
        result = [dateFormatter stringFromDate:date];
    }
    
    return result;
}

- (void)updateLastRefreshDateViewWithCurrentDate {
    self.lastRefreshDate = [NSDate date];
    NSString *lastRefreshText = [NSString stringWithFormat:[Common localizedStringWithLocalisationPrefix:@"BaseOperationItemListViewController.lastRefreshLabel.text"], self.formattedLastRefreshDate];
    _lastRefreshLabel.text = lastRefreshText;
    _lastRefreshLabel.accessibilityValue = self.formattedLastRefreshDate;
}

- (BOOL)shouldReloadFilteredDataFromServer {
    return (self.hasMoreDataOnServer || self.currentPageIndex > 0);
}

- (BOOL)hasMoreDataOnServer {
    return (self.maxRecordCount > self.sourceItems.count);
}

- (NSUInteger)nextPageIndex {
    return (self.hasMoreDataOnServer) ? self.currentPageIndex +1 : self.currentPageIndex;
}

- (void)enableAllButtons:(BOOL)enable {
    [self enableActionButton:enable];
//    [self enableActionLogButton:enable];
    [self enableRefreshButton:enable];
    [self enableSortButton:enable];
}

- (void)enableActionButton:(BOOL)enable {
    [[self actionButton] setEnabled:enable];
}

- (void)enableRefreshButton:(BOOL)enable {
    [[self refreshButton] setEnabled:enable];
    self.refreshButton.image = [[UTThemeManager sharedTheme]refreshBarButtonImageForState:((enable)
                                                                                           ? UIControlStateNormal
                                                                                           : UIControlStateDisabled)];
}

//- (void)enableActionLogButton:(BOOL)enable {
//    [[self actionLogButton] setEnabled:enable];
//    self.actionLogButton.image = [[UTThemeManager sharedTheme]processLogBarButtonImageForState:((enable)
//                                                                                           ? UIControlStateNormal
//                                                                                           : UIControlStateDisabled)];
//}

- (void)enableSortButton:(BOOL)enable {
    [[self sortButton] setEnabled:enable];
    self.sortButton.image = [[UTThemeManager sharedTheme]sortBarButtonImageForState:((enable)
                                                                                    ?
                                                                                     ((!self.sortView.isHidden) ?
                                                                                     UIControlStateSelected
                                                                                     :UIControlStateNormal)
                                                                                    : UIControlStateDisabled)];
}

- (void)enableFilterButton:(BOOL)enable {
    [[self filterButton] setEnabled:enable];
    self.filterButton.image = [[UTThemeManager sharedTheme]filterBarButtonImageForState:((enable)
                                                                                     ? UIControlStateNormal
                                                                                     : UIControlStateDisabled)];
}

- (void)fetchOperationItemsWithBlock:(void (^)(id data))block {
    [[OperationsStore sharedStore] loadOperationItemsForServer:self.currentServer
                                          withOperationItemTyp:[self.sourceItemClass operationItemTypeForClass]
                                             withRequestFilter:self.requestFilterForReload
                                         withRequestIdentifier:self
                                                      andBlock:^(id data, NSUInteger maxRecordCount,
                                                                 NSUInteger maxFilteredRecordCount, NSError *error)
    {
      if (!error) {
          self.maxRecordCount = maxRecordCount;
          self.maxFilteredRecordCount = maxFilteredRecordCount;
          if (block) {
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

- (void)refreshData {
    [self refreshData:nil];
}

- (void)refreshData:(id)sender {
    if (self.isLoading) {
        return;
    }
     self.loading = YES;
    _userRefresh = [sender isEqual:self.refreshButton];

    if (_userRefresh) {
        self.reloadCurrentRecordCount = _userRefresh;
    }
    
    [SVProgressHUD show];
    [self fetchOperationItemsWithBlock:^(id data) {
        self.reloadCurrentRecordCount = NO;
        self.loading = NO;
        if (self.isLoadMore) {
            // add"
           self.sourceItems = [[self.sourceItems arrayByAddingObjectsFromArray:data] mutableCopy];
            self.loadMore = NO;
        } else {
            self.sourceItems = data;
        }
        
        if (self.sourceItems.count == 0) {
            [self enableAllButtons:NO];
        } else {
            [self enableAllButtons:YES];
            
            // only delete selected items if refresh button was tapped
            if (_userRefresh) {
                [self.selectedItems removeAllObjects];
            }
            
            // trigger sort "clientside" if no server sort is nessesary
            if ([self sortView] && !self.shouldReloadFilteredDataFromServer) {
                [[self sortView] triggerSortWithCurrentValues];
            }
        }
        
        self.currentActions = [self operationItemActionsForSelectedOperationItems];
        [self enableActionButton:([self.currentActions count] > 0)];
        
        [self updateLastRefreshDateViewWithCurrentDate];
        [[self tableView] reloadData];
        [self updateStatusBarItemStatistic];
        
        [SVProgressHUD dismiss];
    }];
}

- (void)cancelRefreshData {
    self.loading = NO;
   [SVProgressHUD dismiss];
   [[OperationsStore sharedStore]cancelRequestWithRequestIdentifier:self];
}

- (void)refreshSelectedData {
    [[OperationsStore sharedStore]loadOperationItemsForServer:self.currentServer withOperationItemTyp:[self.sourceItemClass operationItemTypeForClass] andOperationItemsToUpdate:self.selectedItems withRequestIdentifier:self andBlock:^(id data, NSError *error) {
        
        if (!error) {
            // find items in current source
            for (BaseOperationItem *newItem in data) {
                NSUInteger idx = [self.sourceItems indexOfObject:newItem];
                if (idx != NSNotFound) {
                    // replace them
                    [self.sourceItems replaceObjectAtIndex:idx withObject:newItem];
                }
            }
            
            [self.tableView reloadData];
            
        } else {
            UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
            [alert show];
        }
    }];
}

- (UITableViewCell *)handleMessageCell {
    if (self.hasNoResults) {
        if (self.isLoading) {
            return [BaseUITableViewController loadingCellforTableView:self.tableView];
        } else {
            return [BaseUITableViewController emptyCellforTableView:self.tableView];
        }
    }
    return nil;
}

- (UITableViewCell *)handleLoadMoreCellWithIndexPath:(NSIndexPath *)indexPath {
    if (self.hasMoreDataOnServer
        && self.maxFilteredRecordCount > indexPath.row
        && self.sourceItems.count == indexPath.row)
    {
        return [BaseUITableViewController loadMoreCellforTableView:self.tableView];
    }
    return nil;
}

- (BOOL)handleLoadMoreActionWithIndexPath:(NSIndexPath *)indexPath {
    BOOL result = NO;
    if (self.hasMoreDataOnServer
        && self.sourceItems.count == indexPath.row) {
        self.currentPageIndex += 1;
        self.loadMore = YES;
        [self refreshData];
        result = YES;
    }
    return result;
}

//- (void)showServerActivitiesInfo:(id)sender event:(UIEvent*)event {
//    UIImage *selected = [[UTThemeManager sharedTheme]processLogBarButtonImageForState:UIControlStateSelected];
//    UIImage *normal = [[UTThemeManager sharedTheme]processLogBarButtonImageForState:UIControlStateNormal];
//
//    if ([self.actionLogButton.image isEqual:normal]) {
//        if (Common.isIPad) {
//            // iPhone don't need a "selected state", because the screens are fullscreen size...
//            self.actionLogButton.image = selected;
//        }
//     
//        // workarround, because we need a sender with "bounds", which BarButton doesn't have
//        // [[event.allTouches anyObject] view]
//        [self showServerActivities:sender];
//    } else {
//        if (Common.isIPad) {
//            self.actionLogButton.image = normal;
//            [self hidePopover];
//        }
//    }
//}

- (void)hidePopover {
    if (self.infoPopover && self.infoPopover.isPopoverVisible) {
        [self.infoPopover dismissPopoverAnimated: YES];
    }
//    self.actionLogButton.image = [[UTThemeManager sharedTheme]processLogBarButtonImageForState:UIControlStateNormal];
    if (self.requestFilter.filter.count) {
        self.filterButton.image = [[UTThemeManager sharedTheme]filterBarButtonImageForState:kUIControlStateActive];
    } else {
        self.filterButton.image = [[UTThemeManager sharedTheme]filterBarButtonImageForState:UIControlStateNormal];
    }
}

- (void)updateStatusBarItemStatistic {
    NSString *message;
    
    NSString *itemCountString;
    
    if (self.hasMoreDataOnServer) {
        itemCountString = [NSString stringWithFormat:@"%d (%d)", self.sourceItems.count, self.maxRecordCount];
    } else {
        itemCountString = [NSString stringWithFormat:@"%d", self.sourceItems.count];
    }
    
    if (self.tableView.allowsSelection) {
        message = [NSString stringWithFormat:@"%@/%d", itemCountString, self.selectedItems.count];
    } else {
        message = itemCountString;
    }
    
    if (self.filterSummary) {
        message = [message stringByAppendingFormat:@" Filter: %@", [self filterSummary]];
    }
    
    [self setToolbarMessage:message];
}

- (void)setToolbarMessage:(NSString *)message {
    [[self toolbarViewLabel] setText:message];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [[self navigationController] setToolbarHidden:NO animated:YES];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    // for iPhone, because every dialog causes
    // this event after closing (like Info Dialog, Processes,...)
    if (_isInit) {
        [self refreshData];
    }
    
    _isInit = NO;
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self cancelRefreshData];
    [self hidePopover];
}

- (void)viewDidLoad {
    [super viewDidLoad];

    _isInit = YES;
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:OperationItemCell.nibName bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:OperationItemCell.cellIdentifier];
    
    [self initNavigationBar];
    [self initToolBar];
}

- (void)presentPopoverControllerWithViewController:(UIViewController *)viewController sender:(id)sender  {
    UINavigationController *navController = [[UINavigationController alloc]initWithRootViewController:viewController];
    
    if (Common.isIPad) {
        // Make a rectangle that the frame of the button relative to 
        // our table view
        BOOL isBarbutton = NO;
        CGRect rect;
        if ([sender respondsToSelector:@selector(bounds)]) {
           rect = [[self view] convertRect:[sender bounds] fromView:sender];
        } else {
            if ([sender isKindOfClass:[UIBarButtonItem class]]) {
                isBarbutton = YES;
            } else {
                return;
            }
        }

        if (self.infoPopover && self.infoPopover.isPopoverVisible) {
            [self hidePopover];
            return;
        }
        
        [self setInfoPopover:[[UIPopoverController alloc] initWithContentViewController:navController]];
        self.infoPopover.delegate = self;
        
        // we must reset background for the popovers with special BackgroundView
        [navController.navigationBar setBackgroundImage:nil forBarMetrics:UIBarMetricsDefault];
        
        [[self infoPopover] setPopoverBackgroundViewClass:[PopoverBackgroundView class]];
        // we had problems with sizing of the action popover (to small if we use the views size), wich is a ButtonTableView. The popoverContentSize fits, but is to small for eg. ProcessLog PopOver.
        // get the MAX size is the easiest workarround for now.
        [[self infoPopover] setPopoverContentSize:CGSizeMake(MAX(self.infoPopover.popoverContentSize.width, viewController.view.frame.size.width),                                                             viewController.view.frame.size.height)];

        if (isBarbutton) {
            [[self infoPopover] presentPopoverFromBarButtonItem:sender
                                       permittedArrowDirections:UIPopoverArrowDirectionAny
                                                       animated:YES];

        } else {
            [[self infoPopover] presentPopoverFromRect:rect
                                                inView:[self view] 
                              permittedArrowDirections:UIPopoverArrowDirectionAny 
                                              animated:YES];
        }
    } else {
        [self presentViewController:navController animated:YES completion:NULL];
    }
}

#pragma mark - PopOverDelegate 
- (void)popoverControllerDidDismissPopover:(UIPopoverController *)popoverController {
//    self.actionLogButton.image = [[UTThemeManager sharedTheme]processLogBarButtonImageForState:UIControlStateNormal];
}

#pragma mark - OperationItemCellDelegate

- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell {
    return [[self tableView] indexPathForCell:cell];
}

- (void)showItemInfo:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    // get the item for the index path
    BaseOperationItem *detail = [self operationItemForRowAtIndexPath:indexPath];
    
    CGSize frameSize = ((Common.isIPad) ? CGSizeMake(400, 500)
                        : CGSizeMake([self view].frame.size.width, [self view].frame.size.height));
    
    // Create a new DetailViewController and set its item
    OperationItemDetailViewController *detailController = [[OperationItemDetailViewController alloc] initWithDetailObject:detail andFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];
    
    [detailController setTitle:[detail title]];
     self.shouldClosePopoverOnInterfaceRotation = YES;
    [self presentPopoverControllerWithViewController:detailController sender:sender];
}

- (void)showServerActivities:(id)sender {
    CGSize frameSize = ((Common.isIPad) ? CGSizeMake(400, 500)
                        : CGSizeMake([self view].frame.size.width, [self view].frame.size.height));
    
    // Create a new DetailViewController and set its item
    ServerActivitiesQuickInfoViewController *detailController = [[ServerActivitiesQuickInfoViewController alloc] initWithServer:self.currentServer andFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];
    
    self.shouldClosePopoverOnInterfaceRotation = NO;
    [self presentPopoverControllerWithViewController:detailController sender:sender];
}

- (NSArray *)operationItemActionsForSelectedOperationItems {
    self.currentActions = [self.sourceItemClass operationItemActionsForOperationItems:[self selectedItems]
                                                                           andVersion:[[self currentServer] version]];
    return self.currentActions;
}

#pragma mark - Actions

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
    if ([actionSheet tag] == ActionsDialogTagNumber) {
        if ([actionSheet cancelButtonIndex] != buttonIndex) {
            [self handleActionWithIndex:buttonIndex];
        }
    }
}

- (void)handleActionWithIndex:(NSUInteger)index {
    [self hidePopover];
    
    NSArray *operationItemActions = [self operationItemActionsForSelectedOperationItems];
    self.currentOperationItemAction = [operationItemActions objectAtIndex:index];
    
    NSString *message = [NSString stringWithFormat:self.currentOperationItemAction.title, self.selectedItems.count];
    if (self.currentOperationItemAction.isParameterless
        && !self.currentOperationItemAction.customPopUpController) {
        [self postCommandWithMessage:message parametersViewController:nil andBlock:^(id data, NSError *error) {
            if (error) {
                UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
                [alert show];
            } else {
                [Common showCommandExecutionResultDialog:data forUIViewController:self];
            }
        }];
        return;
    }
    
    // popup/parameter handling
    UINavigationController *navigationController;
    
    // if we have an custom popup controller configured in actions plist,
    // it must be conforme the "CustomActionPopUpController" protocol,
    // which needs an init method with OperationItem parameter
    if (self.currentOperationItemAction.customPopUpController) {
        Class myClass = NSClassFromString(self.currentOperationItemAction.customPopUpController);
        id<CustomActionPopUpController> customController = [(id <CustomActionPopUpController>)[myClass alloc] initWithOperationItem:[self.currentOperationItemAction.operationItems objectAtIndex:0]];
        
        navigationController = [[UINavigationController alloc]
                                initWithRootViewController:(UIViewController *)customController];
    } else {
        OperationItemActionParametersViewController *actionParametersController = [[OperationItemActionParametersViewController alloc] initWithOperationItemAction:self.currentOperationItemAction];
        [actionParametersController setDelegate:self];
        
        navigationController = [[UINavigationController alloc]
                                initWithRootViewController:actionParametersController];
    }
    
    [navigationController setModalPresentationStyle:UIModalPresentationFormSheet];
    [navigationController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
    [self presentViewController:navigationController animated:YES completion: nil];
}

- (void)chooseAction:(id)sender event:(UIEvent *)event {
    // possible workarround, because we need a sender with "bounds", which BarButton doesn't have
    // [[event.allTouches anyObject] view]

    NSArray *actions = [self operationItemActionsForSelectedOperationItems];
    if (!actions.count) {
        [self.tableView reloadData];
        return;
    }
    
    NSString *title = [Common localizedStringWithLocalisationPrefix:@"BaseOperationItemListViewController.ActionSheet.title"];
    
    if (Common.isIPad) {
        ActionsTableViewController *actionsController = [[ActionsTableViewController alloc] initWithTitle:title currentServer:self.currentServer currentSelectedItems:self.selectedItems andOperationItemActionsForSelectedOperationItems:actions];
        actionsController.onDidClickedButton = ^(ButtonTableViewController *buttonController, NSInteger buttonIndex) {
            [self handleActionWithIndex:buttonIndex];
        };
        actionsController.onDidResized = ^(ButtonTableViewController *buttonController, CGRect frame) {
            if (self.infoPopover && self.infoPopover.popoverVisible) {
                [[self infoPopover] setPopoverContentSize:CGSizeMake(MAX(self.infoPopover.popoverContentSize.width, frame.size.width),frame.size.height)];
            }
        };
        actionsController.onError = ^(ButtonTableViewController *buttonController, NSError *error) {
            UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
                if (self.infoPopover && self.infoPopover.popoverVisible) {
                    [self.infoPopover dismissPopoverAnimated:NO];
                }
            }];
            [alert show];
        };
        
        self.shouldClosePopoverOnInterfaceRotation = YES;
        [self presentPopoverControllerWithViewController:actionsController sender:sender];
    } else {
        // iPhone
        if (_actionSheet && _actionSheet.isVisible) {
            [_actionSheet dismissWithClickedButtonIndex:_actionSheet.cancelButtonIndex animated:YES];
            return;
        }
        
        _actionSheet = [[UIActionSheet alloc] initWithTitle:title
                                                   delegate:self
                                          cancelButtonTitle:nil
                                     destructiveButtonTitle:nil
                                          otherButtonTitles:nil];
        
        [_actionSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
        [_actionSheet setTag:ActionsDialogTagNumber];
        
        NSMutableArray *actionTitles = [[NSMutableArray alloc] init];
        int count = self.selectedItems.count;
        
        for (OperationItemAction *action in self.operationItemActionsForSelectedOperationItems) {
            if (!action.isHidden) {
                [actionTitles addObject:[NSString stringWithFormat:action.title, count]];
            }
        }
        
        for (NSString *actionTitle in actionTitles) {
            [_actionSheet addButtonWithTitle:actionTitle];
        }
        
        if ([_actionSheet numberOfButtons] > 0) {
            [_actionSheet addButtonWithTitle:[Common localizedString:@"Cancel" withLocalisationPrefix:@"Simple"]];
            [_actionSheet setCancelButtonIndex:[actionTitles count]];
            [_actionSheet showFromBarButtonItem:[self actionButton] animated:YES];
        }

/* OLD VERSION - We can't get the needet information from the server! Just keep the code for a while....
        // load capabilities from server
        [SVProgressHUD show];
        [[OperationsStore sharedStore]loadCapabilityIdentifiersForServer:self.currentServer andOperationItems:self.selectedItems withRequestIdentifier:self andBlock:^(id data, NSError *error) {
            [SVProgressHUD dismiss];
            if (!error) {
                NSMutableArray *actionTitles = [OperationItemAction actionTitlesForSelectedItem:self.selectedItems andPossibleActions:actions andCapabilityList:data];
                if (_actionSheet && _actionSheet.isVisible) {
                    [_actionSheet dismissWithClickedButtonIndex:_actionSheet.cancelButtonIndex animated:YES];
                    return;
                }
                _actionSheet = [[UIActionSheet alloc] initWithTitle:title
                                                           delegate:self
                                                  cancelButtonTitle:nil
                                             destructiveButtonTitle:nil
                                                  otherButtonTitles:nil];
                
                [_actionSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
                [_actionSheet setTag:ActionsDialogTagNumber];
                
                for (NSString *actionTitle in actionTitles) {
                    [_actionSheet addButtonWithTitle:actionTitle];
                }
                
                if ([_actionSheet numberOfButtons] > 0) {
                    [_actionSheet addButtonWithTitle:[Common localizedString:@"Cancel" withLocalisationPrefix:@"Simple"]];
                    [_actionSheet setCancelButtonIndex:[actionTitles count]];
                    [_actionSheet showFromBarButtonItem:[self actionButton] animated:YES];
                }
            } else {
                UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
                [alert show];
            }
        }];
*/
    }
}

- (void)postCommandForPropertyDialogWithParametersViewController: (OperationItemActionParametersViewController *) actionParametersViewController andBlock:(void (^)(id data, NSError *error))block {
    [self postCommandWithMessage:self.currentOperationItemAction.title parametersViewController: (OperationItemActionParametersViewController *) actionParametersViewController andBlock:block];
}

- (void)postCommandWithMessage:(NSString *)message parametersViewController: (OperationItemActionParametersViewController *) actionParametersViewController andBlock:(void (^)(id data, NSError *error))block{
    UTAlertView *alert = [[UTAlertView alloc]initWithDefaultOkCancelButtonsAndTitle:[Common localizedStringWithLocalisationPrefix:@"BaseOperationItemListViewController.AlertView.ActionExecute.title"]
                                                                        message:message
    onOk:^{
        if (actionParametersViewController) {
            actionParametersViewController.executeButton.enabled = YES;
        }
        [self postCommands:self.currentOperationItemAction.executionCommands withBlock:block];
    } onCancel:^{
        if (actionParametersViewController) {
            actionParametersViewController.executeButton.enabled = YES;
        }
    }];
    
    [alert show];
}

- (void)postCommands:(NSArray *)commands withBlock:(void (^)(id data, NSError *error))block {
    if (commands.count) {
        [SVProgressHUD show];

        __block NSMutableArray *results = [[NSMutableArray alloc] init];
        __block NSError *executionError;
        __block NSInteger commandExecutions = commands.count;
        __block NSInteger commandExecutionsCounter = 0;
        
        void (^executeCommand) (id data, NSError *error) = ^(id data, NSError *error) {
            if (data) {
                commandExecutionsCounter++;
                [results addObject:data];
                if (commandExecutionsCounter == commandExecutions) {

                    block(results, error);
                    if (self.currentOperationItemAction.shouldRefreshList) {
                        // Reload all data! We have a new Item or some are gone...
                        self.reloadCurrentRecordCount = YES;
                        [self refreshData];
                    } else if (self.currentOperationItemAction.shouldRefreshSelected){
                        // reload only selected items if defined in action (UpdateAction refreshes by default)
                        [self refreshSelectedData];
                    }

                    [SVProgressHUD dismiss];
                }
            } else {
                if (error && !executionError) {
                    executionError = error;
                    block(nil, executionError);
                    [SVProgressHUD dismiss];
                }
            }
        };
        
        for (NSString *commandString in commands) {
            ActionCommand *command = [[ActionCommand alloc] init];
            command.serverId = self.currentServer.serverId;
            command.commandString = commandString;
            
            [[OperationsStore sharedStore] executeCommand:command forServer:self.currentServer withRequestIdentifier:self andBlock:executeCommand];
        }
    }
}

- (BaseOperationItem *)operationItemForRowAtIndexPath:(NSIndexPath *)indexPath {
    return [self operationItemForIndex:[indexPath row]];
}

- (BaseOperationItem *)operationItemForIndex:(NSUInteger)index {
    return ([self sourceItems]) ? [[self sourceItems] objectAtIndex:index] : nil;    
}

- (RequestFilter *)requestFilter {
    if (!_requestFilter) {
        _requestFilter = [[RequestFilter alloc]init];
        _requestFilter.pageSize = [[SettingsManager sharedManager] maxRecordsPerPage];
    }
    
    _requestFilter.pageIndex = self.currentPageIndex;
    _requestFilter.filter = [[ListFilterProperty dictionaryForListFilterPropertiesWithValues:self.filterItems] mutableCopy];

    if (self.sortItems.count) {
        KeyLabelValue *sortItem = [self.sortItems objectAtIndex:self.currenSortItemIndex];
        _requestFilter.orderBy = sortItem.key;
    }

    _requestFilter.sortDirection = self.currentSortDirection;
    
    return _requestFilter;
}

- (RequestFilter *)requestFilterForReload {
    RequestFilter *filter = [self.requestFilter copy];
    
    // make sure we load all data, if User hits refresh, sorts or filters  after paging
    if (self.reloadCurrentRecordCount) {
        filter.pageIndex = 0;
        filter.pageSize = (self.requestFilter.pageIndex +1) * self.requestFilter.pageSize;
    }
    
    return filter;
}


#pragma mark - Filter
- (NSArray *)filterItems {
    if (!_filterItems) {
        _filterItems = [self.sourceItemClass entityFilterProperties];
        
        if (_filterItems) {
            [self refreshListFilterPropertyValuesFromUserDefault];
        }
    }
    return _filterItems;
}

- (NSString *)keyPrefixForSavedFilterParameters {
    return NSStringFromClass(self.sourceItemClass);
}

- (NSString *)filterSummary {
    NSString *filterSummary;
    NSMutableArray *helperArray = [[NSMutableArray alloc] init];
    for (ListFilterProperty *listFilterProperty in self.filterItems) {
        if (listFilterProperty.filterValues.count) {
            [helperArray addObject:[NSString stringWithFormat:@"%@=%@", listFilterProperty.title, [listFilterProperty.filterValues componentsJoinedByString:@"/"]]];
        }
    }
    if ([helperArray count]) {
        filterSummary = [helperArray componentsJoinedByString:@", "];
    }
    
    return filterSummary;
}

- (void)saveListFilterPropertiesAsUserDefault {
    NSData *myEncodedObject = [NSKeyedArchiver archivedDataWithRootObject:self.filterItems];
    [[SettingsStoreUserDefaults sharedStore]
     setObject:myEncodedObject forKey:[self.keyPrefixForSavedFilterParameters stringByAppendingString:kLastFilterKey]];
}

- (void)refreshListFilterPropertyValuesFromUserDefault {
    NSMutableArray *savedFilter = [[NSMutableArray alloc] init];
    
    NSData *myEncodedObject = [[SettingsStoreUserDefaults sharedStore]
                               objectForKey:[self.keyPrefixForSavedFilterParameters stringByAppendingString:kLastFilterKey]];
    
    if (myEncodedObject && [myEncodedObject isKindOfClass:[NSData class]]) {
        id unarchived = [NSKeyedUnarchiver unarchiveObjectWithData: myEncodedObject];
        if ([unarchived isKindOfClass:[NSMutableArray class]]) {
            savedFilter = (NSMutableArray *) unarchived;
        }
    }
    
    for (ListFilterProperty *savedFilterProperty in savedFilter) {
        NSUInteger foundIdx = [self.filterItems indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
            if ([savedFilterProperty  isEqual:obj]) {
                *stop = YES;
                return YES;
            }
            return NO;
        }];
        
        if (foundIdx != NSNotFound) {
            ListFilterProperty *filterProperty = [self.filterItems objectAtIndex:foundIdx];
            if (!filterProperty.filterValues.count) {
                filterProperty.filterValues = savedFilterProperty.filterValues;
            }
        }
    }
}

- (void)showFilterDialog:(id)sender {
    self.filterButton.image = [[UTThemeManager sharedTheme]filterBarButtonImageForState:UIControlStateSelected];
    ListFilterListViewController *filterController = [[ListFilterListViewController alloc] initWithListFilterProperties:self.filterItems andStyle:UITableViewStyleGrouped];
    filterController.delegate = self;
    filterController.modalInPopover = YES;

    CGSize frameSize = ((Common.isIPad) ? CGSizeMake(300, 300)
                        : CGSizeMake(self.view.frame.size.width, self.view.frame.size.height));
    filterController.view.frame = CGRectMake(0, 0, frameSize.width, frameSize.height);

    _shouldClosePopoverOnInterfaceRotation = NO;
    [self presentPopoverControllerWithViewController:filterController sender:sender];
}

- (void)listFilterListViewController:(ListFilterListViewController *)listFilterListViewController
                       doneFiltering:(BOOL)done {
    
    if (self.infoPopover && self.infoPopover.isPopoverVisible) {
        [self hidePopover];
    }
    
    if (done) {
        // save filter
        [self saveListFilterPropertiesAsUserDefault];
        // deselect all
        [self deselectAllCells:nil];
        
        // decide if we have to sort on the server!
        if (self.shouldReloadFilteredDataFromServer) {
            self.reloadCurrentRecordCount = YES;
            [self refreshData];
        } else {
            // first save data
            if (!_unfilteredData) {
                _unfilteredData = [NSMutableArray arrayWithArray:self.sourceItems];
            }
            self.sourceItems =  [[Common filterArray:_unfilteredData usingRequestFilter:self.requestFilter] mutableCopy];
            [[self tableView] reloadData];
            [self updateStatusBarItemStatistic];
        }
    }
    
    [self handleFilterButtonDisplay];
    
    [self dismissViewControllerAnimated:YES completion:NULL];
}

- (void)handleFilterButtonDisplay {
    self.filterButton.image = [[UTThemeManager sharedTheme]filterBarButtonImageForState:((self.requestFilter.filter.count)
                                                                                             ? kUIControlStateActive
                                                                                             : UIControlStateNormal)];
}

#pragma mark - Sort
- (void)toggleSortBar:(id)sender {
    if (!_sortView) {
        return;
    }
    
    [self hidePopover];
    
    if (_sortView.isHidden) {
        [_sortView setHidden:NO animated:YES];
    } else {
        [_sortView setHidden:YES animated:YES];
    }
}

- (NSArray *)sortItems {
    if (!_sortItems) {
        _sortItems = [self.sourceItemClass entitySortColumnTitles];
    }
    return _sortItems;
}

- (NSArray *)sortItemsForSortView:(SortView *)sortView {
    return self.sortItems;
}

- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
    // scrolls back to the top only, when not refreshed!
    if (!_userRefresh) {
        if (self.tableView.contentOffset.y > 0.0f) {
            [self.tableView scrollRectToVisible:CGRectMake(0, 0, 1, 1) animated:YES];
        }
    }
    _userRefresh = NO;
    
    KeyLabelValue *item = nil;
    
    if (self.sortItems.count) {
        item = [self.sortItems objectAtIndex:index];
    }
    
    if (item) {
        self.currentSortDirection = sortDirection;
        self.currenSortItemIndex = index;

        // save sort
        [self saveSortWithIndex:index];
        // deselect all
        [self deselectAllCells:nil];

        // decide if we have to sort on the server!
        if (self.shouldReloadFilteredDataFromServer) {
            self.reloadCurrentRecordCount = YES;
            [self refreshData];
        } else {
            [[self sourceItems] sortUsingDescriptors:[self.sourceItemClass sortDescriptorsForKey:item.key sortDirection:sortDirection]];
            [[self tableView] reloadData];
        }
    }
}

- (NSString *)keyPrefixForSavedSortParameters {
    return NSStringFromClass(self.sourceItemClass);
}

- (void)sortView:(SortView *)sortView didHide:(BOOL)hide {
    CGRect tableFrame = self.tableView.frame;
    [[self tableView]setFrame:CGRectMake(tableFrame.origin.x, 
                                         0, 
                                         tableFrame.size.width, 
                                         tableFrame.size.height)];

    self.sortButton.image = [[UTThemeManager sharedTheme]sortBarButtonImageForState:UIControlStateNormal];
}

- (void)sortView:(SortView *)sortView didShowWithRect:(CGRect)rect {
    CGRect tableFrame = self.tableView.frame;
    [[self tableView]setFrame:CGRectMake(tableFrame.origin.x, 
                                         rect.size.height + rect.origin.y, 
                                         tableFrame.size.width, 
                                         tableFrame.size.height)];

    self.sortButton.image = [[UTThemeManager sharedTheme]sortBarButtonImageForState:UIControlStateSelected];
}

- (void)saveSortWithIndex:(NSUInteger)itemIndex {
    if (!self.sortItems.count) {
        return;
    }
    KeyLabelValue *sortItem = [self.sortItems objectAtIndex:itemIndex];
    
    [[SettingsStoreUserDefaults sharedStore] setObject:sortItem.key forKey:[self.keyPrefixForSavedSortParameters stringByAppendingString:kLastKeyLabelValueKey]];
    
    [[SettingsStoreUserDefaults sharedStore] setInteger:_currentSortDirection forKey:[self.keyPrefixForSavedSortParameters stringByAppendingString:kLastSortDirection]];
    
    [[SettingsStoreUserDefaults sharedStore] synchronize];
}

- (void)restoreSavedSort {
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSString *lastKeyLabelValueKey = [defaults objectForKey:[self.keyPrefixForSavedSortParameters stringByAppendingString:kLastKeyLabelValueKey]];
    
    if (lastKeyLabelValueKey) {
        self.currenSortItemIndex = [self.sortItems indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
            if ([obj class] == [KeyLabelValue class]) {
                if ([[(KeyLabelValue *)obj key] isEqual:lastKeyLabelValueKey]) {
                    *stop = YES;
                    return YES;
                }
            }
            return NO;
        }];
        
        if (self.currenSortItemIndex > self.sortItems.count -1) {
            self.currenSortItemIndex = 0;
        }
    }
    
    id lastSortDirection = [defaults objectForKey:[self.keyPrefixForSavedSortParameters stringByAppendingString:kLastSortDirection]];
    if (lastSortDirection) {
        self.currentSortDirection =  [lastSortDirection intValue];
    }
}

#pragma mark - ActionPropertiesViewControllerDelegate
- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    // this method must be used to do validation and context dependend stuff on Parameters, like hiding
    // the parameters controller ask to validate all parameter values. At this time we enable/disable the "done" button.
    // also it's necessary to set the validation flag (validParameterValue) to be able to visualising validation issues

    // Attention parameter value would be cleaned if !parameter.hasValidParameterValue
    // and therefore the parameter has NO Value. But this happens after evaluating in this method.
    // This means, that the current parameter value maybe only temporary, so always check
    // hasValidParameterValue if you want to work with parameter values!

    // base required field validation
    if (parameter.isRequired) {
        parameter.validParameterValue = (parameter.hasContent);
    } else {
        parameter.validParameterValue = YES;
    }
    
    return parameter.validParameterValue;
}

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController didChangeOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction {
    // values are set, in this method we have to call the real process (execute!)
    // override/re-implement, if you want something special....
    if (operationItemAction) {
        [operationItemAction saveChoosenParameterValuesAsUserDefault];
        [self postCommandForPropertyDialogWithParametersViewController:actionParametersViewController
              andBlock:^(id data, NSError *error) {
                  actionParametersViewController.executeButton.enabled = YES;
                  if (error) {
                      UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
                      [alert show];
                  } else {
                      [self dismissViewControllerAnimated:YES completion:^{
                          [Common showCommandExecutionResultDialog:data forUIViewController:self];
                      }];
                  }
              }];
    } else {
        [self cancelRefreshData];
        [self dismissViewControllerAnimated:YES completion:NULL];
    }
}

#pragma mark - Table Helper

- (void)selectCell:(UITableViewCell *)cell {
    if ([cell respondsToSelector:@selector(setSelectedStyle:)]) {
        [cell performSelector:@selector(setSelectedStyle:) withObject:@"YES"];
    }
}

- (void)deselectCell:(UITableViewCell *)cell {
    if ([cell respondsToSelector:@selector(setSelectedStyle:)]) {
        [cell performSelector:@selector(setSelectedStyle:) withObject:@"NO"];
    }
}

- (void)selectTableViewCellForCurrentItem:(id)currentItem
                  forMaxiumSelectionCount:(NSUInteger)maximumSelectionCount atIndexPath:(NSIndexPath *)indexPath{

    // uncheck handling
    if ([[self selectedItems] indexOfObject:currentItem] != NSNotFound) {
        [[self selectedItems] removeObject:currentItem];
        [self deselectCell:[self.tableView cellForRowAtIndexPath:indexPath]];
        [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
        return;
    }
    
    if (maximumSelectionCount <= self.selectedItems.count) {
        if (maximumSelectionCount == 1) {
            // deselect the other cell and select this one
            [self selectCellAtIndexPath:indexPath];
        }
        [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
        return;
    }
    
    UITableViewCell *cell = [self.tableView cellForRowAtIndexPath:indexPath];
    [self selectCell:cell];
    [[self selectedItems] addObject:currentItem];
    [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
}

- (NSMutableArray *)selectedItems {
    if (!_selectedItems) {
        _selectedItems = [[NSMutableArray alloc] init];
    } else {
        // make sure we got the latest data
        NSMutableArray *freshSelectedItems = [[NSMutableArray alloc] init];

        if (self.sourceItems.count) {
            for (id item in _selectedItems) {
                NSUInteger idx = [self.sourceItems indexOfObject:item];
                if (idx != NSNotFound && self.sourceItems.count) {
                    [freshSelectedItems addObject:[self.sourceItems objectAtIndex:idx]];
                }
            }
        }
        _selectedItems = freshSelectedItems;
    }
    return _selectedItems;
}

- (void)setSelectedItem:(OperationItemActionParameterValue *)selectedItem {
    [[self selectedItems] removeAllObjects];
    
    if (selectedItem) {
        [[self selectedItems] addObject:selectedItem];
    }
}

- (OperationItemActionParameterValue *)selectedItem {
    if (![self selectedItems] || [[self selectedItems] count] == 0) {
        return nil;
    }
    return [[self selectedItems] objectAtIndex:0];
}

- (void)deselectCellAtIndexPath:(NSIndexPath *)indexPath { 
    [self deselectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
    [self setSelectedItem:nil];
}

- (void)selectCellAtIndexPath:(NSIndexPath *)indexPath {
    NSIndexPath *oldPath = [NSIndexPath indexPathForRow:
                            [[self sourceItems] indexOfObject:[self selectedItem]]
                                              inSection:indexPath.section];
    
    [self deselectCellAtIndexPath:oldPath];
    
    [self selectCell:[[self tableView] cellForRowAtIndexPath:indexPath]];
    [self setSelectedItem:[self.sourceItems objectAtIndex:indexPath.row]];
}

- (void)deselectAllCells:(id)sender {
    [self.selectedItems removeAllObjects];
    [self.tableView reloadData];
    [self updateStatusBarItemStatistic];
}

- (void)selectAllCells:(id)sender {
    [self.selectedItems removeAllObjects];
    [self.selectedItems addObjectsFromArray:self.sourceItems];
    [self.tableView reloadData];
    [self updateStatusBarItemStatistic];
}

#pragma mark - TableViewDelegate

- (NSInteger)maximumSelectionCount {
    return 1;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if ([self handleLoadMoreActionWithIndexPath:indexPath]) {
        return;
    }
    
    [self selectTableViewCellForCurrentItem:[[self sourceItems] objectAtIndex:indexPath.row]
                    forMaxiumSelectionCount:self.maximumSelectionCount
                                atIndexPath:indexPath];
    // Update status bar
    [self updateStatusBarItemStatistic];
    
    self.currentActions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([self.currentActions count] > 0)];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger count = self.sourceItems.count;
    
    if (count == 0) {
        // we need one row for cell for the "Empty message"
        self.noResults = YES;
        self.tableView.allowsSelection = NO;
        count = 1;
    } else {
        self.noResults = NO;
        self.tableView.allowsSelection = YES;
        if (self.hasMoreDataOnServer && self.maxFilteredRecordCount > self.sourceItems.count) {
            // we need on more row for "loadMore cell"
            count += 1;
        }
    }
    return count;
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
    
    return nil;
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    // no background changes for "selected" cells
    // unfortunately the "selected" property has a different meaning in iOS, so we had to workarround this :(
    if (cell.tag == 815) {
        [cell setBackgroundColor:[[UTThemeManager sharedTheme] selectedCellBackgroundColor]];
        return;
    }

    if (indexPath.row % 2 == 0 && !self.noResults) {
        [cell setBackgroundColor:[[UTThemeManager sharedTheme] alternateBackgroundColorForOperationItemCell]];
    } else {
        [cell setBackgroundColor:[[UTThemeManager sharedTheme] backgroundColorForOperationItemCell]];
    }
}

#pragma mark - Misc

- (NSError *)errorForWrongDataSourceKey:(NSString *)dataSourceKey {
    return [NSError errorWithDomain:ERROR_DOMAIN code:-1
                           userInfo:[NSDictionary                                                                            dictionaryWithObject:[NSString stringWithFormat:@"Wrong dataSourceKey=%@", dataSourceKey]forKey:NSLocalizedDescriptionKey]];
}

- (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)fromInterfaceOrientation {
    [super didRotateFromInterfaceOrientation:fromInterfaceOrientation];
    // we don't want to show (and of course have to manually reposition!) the popover
    if (self.shouldClosePopoverOnInterfaceRotation) {
        [self hidePopover];
    }
    if (self.sortView) {
        [self.sortView adjustLayoutToInterfaceOrientation:fromInterfaceOrientation];
    }
}

- (void)loadView {
    [super loadView];
    
    self.tableView = [[UITableView alloc] initWithFrame:self.view.frame style:_style];
    self.tableView.autoresizingMask = (UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth);
    
    [[self tableView] setDelegate:self];
    [[self tableView] setDataSource:self];
    [[self tableView] setRowHeight:OperationItemCell.rowHeight];
    
    if (_style == UITableViewStyleGrouped) {
         self.tableView.backgroundView = [[UTThemeManager sharedTheme]contentBackgroundView];
    } else {
        self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        self.tableView.backgroundColor = [[UTThemeManager sharedTheme]tableBackgroundColor];
    }
    
    // header view used to display last refresh date
    _headerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 15.0f)];
    _lastRefreshLabel = [[UILabel alloc] initWithFrame:CGRectMake(_headerView.frame.origin.x,
                                                                  _headerView.frame.origin.y + 3.0,
                                                                  _headerView.frame.size.width - 10.0f,
                                                                  10.0f)];
    _lastRefreshLabel.accessibilityLabel = @"Last refresh";
    _lastRefreshLabel.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin;
    _lastRefreshLabel.backgroundColor = [UIColor clearColor];
    _lastRefreshLabel.textAlignment = UITextAlignmentRight;
    _lastRefreshLabel.textColor = [[UTThemeManager sharedTheme] textColorForRefreshLabel];
    _lastRefreshLabel.font = [[UTThemeManager sharedTheme]fontOfSize:10.0f];
    [_headerView addSubview:_lastRefreshLabel];
    
    self.tableView.tableHeaderView = _headerView;
    
    [[self view] addSubview:self.tableView];
}

@end
