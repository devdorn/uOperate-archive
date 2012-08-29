//
//  Constants.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

// padding for margins

// for general screen
#define DEFAULT_MARGIN_LEFT     20.0f
#define DEFAULT_MARGIN_RIGHT	20.0f
#define DEFAULT_MARGIN_TOP		20.0f
#define DEFAULT_MARGIN_BOTTOM   20.0f

// UI
#define DEFAULT_TEXT_COLOR [UIColor blackColor]
#define DEFAULT_DESCRIPTION_TEXT_COLOR [UIColor lightGrayColor]
#define DEFAULT_LABEL_BOLD_FONT [UIFont boldSystemFontOfSize:[UIFont labelFontSize]]
#define DEFAULT_LABEL_FONT [UIFont systemFontOfSize:[UIFont labelFontSize]]
#define DEFAULT_VIEW_BACKGROUND_COLOR [UIColor colorWithRed: 208.0f/255.0f green: 210.0f/255.0f blue: 216.0f/255.0f alpha:1.0f]
#define DEFAULT_GROUPED_CELL_BACKGROUND_COLOR [UIColor colorWithRed: 247.0f/255.0f green: 247.0f/255.0f blue: 247.0f/255.0f alpha:1.0f]

#define DEFAULT_TEXT_SHADOW_COLOR [UIColor colorWithWhite:0.9f alpha:1.0f];
#define DEFAULT_TEXT_SHADOW_OFFSET CGSizeMake(0.0f, 1.0f);

#define DEFAULT_LABEL_FONT_HEIGHT 21.0f
#define DEFAULT_TAB_BAR_HEIGHT 49.0f
#define DEFAULT_NAVIGATION_BAR_HEIGHT 44.0f
#define DEFAULT_STATUS_BAR_HEIGHT 20.0f
#define DEFAULT_TABLEVIEW_CELL_HEIGHT 44.0f
#define DEFAULT_TEXT_FIELD_HEIGHT 31.0f 

#define DEFAULT_TABLE_SECTION_HEADER_TEXT_COLOR [UIColor colorWithRed: 76.0f/255.0f green: 86.0f/255.0f blue: 108.0f/255.0f alpha:1.0f]
#define DEFAULT_SELECTED_CELL_LABEL_COLOR [UIColor colorWithRed:0.318f green:0.4f blue:0.569f alpha:1.0f]
#define DEFAULT_CELL_DETAIL_TEXT_COLOR [UIColor colorWithRed:0.22f green:0.33f blue:0.53f alpha:1.0f]

// Notification names
#define NOTIFICATION_GLOBAL_TAP @"GlobalTap"
#define NOTIFICATION_OP_IAPV_CHANGED @"OperationItemActionParameterValueChanged"
#define NOTIFICATION_CELL_SELECTED @"CellSelected"
#define NOTIFICATION_AUTHENTICATION_NEEDED @"AuthenticationNeeded"

#define kShowTabbar @"ShowTabbarKey"
#define kGlobalGestureRecognizer @"GlobalGestureRecognizer"
#define kSelectedCellIndexPath @"SelectedCellIndexPath"
#define kSelectedCellTableView @"SelectedCellTableView"
#define kOperationItemActionParameter @"OperationItemActionParameter"
#define kAuthenticationBlock @"AuthenticationBlock"

#define NOTSET_STRING NSLocalizedString(@"Simple.not set", @"Default value if not required")

