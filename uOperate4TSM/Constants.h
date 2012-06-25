//
//  Constants.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

// these are the various screen placement constants used across most the UIViewControllers

// padding for margins

// for general screen
#define DEFAULT_MARGIN_LEFT     20.0f
#define DEFAULT_MARGIN_RIGHT	20.0f
#define DEFAULT_MARGIN_TOP		20.0f
#define DEFAULT_MARGIN_BOTTOM   20.0f

// UI
#define DEFAULT_TEXT_COLOR [UIColor blackColor]
#define DEFAULT_LABEL_BOLD_FONT [UIFont boldSystemFontOfSize:[UIFont labelFontSize]]
#define DEFAULT_LABEL_FONT [UIFont systemFontOfSize:[UIFont labelFontSize]]

#define DEFAULT_LABEL_FONT_HEIGHT 21.0f
#define DEFAULT_TAB_BAR_HEIGHT 49.0f
#define DEFAULT_NAVIGATION_BAR_HEIGHT 44.0f
#define DEFAULT_STATUS_BAR_HEIGHT 20.0f

#define TABLE_SECTION_HEADER_TEXT_COLOR [UIColor colorWithRed: 76.0f/255.0f green: 86.0f/255.0f blue: 108.0f/255.0f alpha:1.0]


// Notification names
#define NOTIFICATION_GLOBAL_TAP @"GlobalTap"

// Keys
#define kShowTabbar @"ShowTabbarKey"
#define kGlobalGestureRecognizer @"GlobalGestureRecognizer"