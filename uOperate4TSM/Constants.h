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
#define DEFAULT_MARGIN_LEFT     20.0
#define DEFAULT_MARGIN_RIGHT	20.0
#define DEFAULT_MARGIN_TOP		20.0
#define DEFAULT_MARGIN_BOTTOM   20.0

// GUI
#define DEFAULT_TEXT_COLOR [UIColor blackColor]
#define DEFAULT_TEXT_BOLD_FONT [UIFont boldSystemFontOfSize:12.]
#define DEFAULT_TEXT_FONT [UIFont systemFontOfSize:12.]

// Notification names
#define NOTIFICATION_OP_VIEW_LOADED  @"OperationsViewLoaded"
#define NOTIFICATION_SHOW_BASE_TABBAR @"ShowBaseTabbar"
#define NOTIFICATION_GLOBAL_TAB @"ShowBaseTabbar"

// Keys
#define kShowTabbar @"ShowTabbarKey"
#define kGlobalGestureRecognizer @"kGlobalGestureRecognizer"