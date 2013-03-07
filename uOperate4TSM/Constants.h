//
//  Constants.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

// for general screen
#define DEFAULT_MARGIN_LEFT     20.0f
#define DEFAULT_MARGIN_RIGHT	20.0f
#define DEFAULT_MARGIN_TOP		20.0f
#define DEFAULT_MARGIN_BOTTOM   20.0f

#define DEFAULT_LABEL_FONT_HEIGHT 21.0f
#define DEFAULT_TAB_BAR_HEIGHT 49.0f
#define DEFAULT_NAVIGATION_BAR_HEIGHT 44.0f
#define DEFAULT_STATUS_BAR_HEIGHT 20.0f
#define DEFAULT_TABLEVIEW_CELL_HEIGHT 44.0f
#define DEFAULT_TEXT_FIELD_HEIGHT 31.0f
#define DEFAULT_BUTTON_HEIGHT 44.0f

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

#define ERROR_DOMAIN @"de.UrwTec.uOperate.ErrorDomain"

#define kUIControlStateActive (1 << 3)

#define HIDDEN_PREDICATE [NSPredicate predicateWithFormat:@"isHidden == NO"]
