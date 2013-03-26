//
//  ExecutionResultViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ExecutionResultViewController.h"
#import "ActionCommand.h"
#import "UIView+Size.h"

#define FONT_SIZE 16.0f

@implementation ExecutionResultViewController

- (id)initWithTitle:(NSString *)title andResults:(NSArray *)resultData{
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        self.title = title;
        
        self.sourceItems = [resultData mutableCopy];
        UIBarButtonItem *doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                                  target:self
                                                                                  action:@selector(done:)];
        
        [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:doneButton, nil]
                                             animated:YES];
    }
    return self;
}

-(void)viewDidLoad {
    [super viewDidLoad];
    
    // for "hidden Feature" Menue
    UILongPressGestureRecognizer *lpgr = [[UILongPressGestureRecognizer alloc]
                                          initWithTarget:self action:@selector(handleLongPress:)];
    lpgr.minimumPressDuration = 1.0; //seconds
    lpgr.delegate = self;
    [self.tableView addGestureRecognizer:lpgr];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    ActionCommand *command = [self.sourceItems objectAtIndex:indexPath.row];
    
    CGSize textSize = [command.resultString
                       sizeWithFont:[[UTThemeManager sharedTheme]fontOfSize:FONT_SIZE]
                       constrainedToSize:
                       CGSizeMake(self.view.width,
                                  self.view.height)
                       lineBreakMode:NSLineBreakByWordWrapping];
    
    CGFloat padding = DEFAULT_MARGIN_TOP + DEFAULT_MARGIN_BOTTOM;
    
    return MIN(textSize.height + padding, self.view.height - DEFAULT_NAVIGATION_BAR_HEIGHT);
}

- (void)done:(id)sender {
    [self.presentingViewController dismissViewControllerAnimated:YES completion:NULL];
}

-(void)handleLongPress:(UILongPressGestureRecognizer *)gestureRecognizer {
    CGPoint p = [gestureRecognizer locationInView:self.tableView];
    
    NSIndexPath *indexPath = [self.tableView indexPathForRowAtPoint:p];
    if (indexPath != nil) {
        ActionCommand *command = [self.sourceItems objectAtIndex:indexPath.row];
        UIMenuItem *info = [[UIMenuItem alloc] initWithTitle:command.commandString action:@selector(hideMenu:)];
        BaseCell *cell =  (BaseCell *)[self.tableView cellForRowAtIndexPath:indexPath];
        [cell becomeFirstResponder];
        
        UIMenuController *menu = [UIMenuController sharedMenuController];
		[menu setMenuItems:[NSArray arrayWithObjects:info, nil]];
		[menu setTargetRect:cell.frame inView:cell.superview];
        [menu setMenuVisible:YES animated:YES];
    }
}

- (void)hideMenu:(id)sender {
	[((UIMenuController *)sender) setMenuVisible:NO animated:NO];
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *messageCell = [self handleMessageCell];
    if (messageCell) {
        return messageCell;
    }
    
    ActionCommand *command = [self.sourceItems objectAtIndex:indexPath.row];
    static NSString *cellIdentifier = @"CellIdentifier";
    BaseCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    
    if (!cell) {
        cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellIdentifier];
        cell.textLabel.font = [[UTThemeManager sharedTheme]fontOfSize:FONT_SIZE];
        cell.textLabel.numberOfLines = 0;
    }
    
    UITextView *textView = nil;
    
    if (command.resultString.length > 1000.0f) {
        UIFont *nonPropFont = [UIFont fontWithName:@"Courier" size:14];
        CGRect textViewFrame = cell.frame;
        
        textView = (UITextView *) [cell viewWithTag:1];
        if (!textView) {
            textView = [[UITextView alloc] initWithFrame:textViewFrame];
            textView.font = nonPropFont;
            textView.editable = NO;
            textView.autoresizingMask = UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth;
            textView.tag = 1;
            [cell.contentView addSubview:textView];
        }
    }

    if (textView) {
        textView.text = command.resultString;
    } else {
        cell.textLabel.text = command.resultString;
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end
