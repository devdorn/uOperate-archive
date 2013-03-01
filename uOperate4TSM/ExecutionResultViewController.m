//
//  ExecutionResultViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ExecutionResultViewController.h"
#import "ActionCommand.h"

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


- (CGFloat)tableView:(UITableView *)t heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    ActionCommand *command = [self.sourceItems objectAtIndex:indexPath.row];
    
    CGSize textSize = [command.resultString sizeWithFont:[[UTThemeManager sharedTheme]fontOfSize:16.0f] constrainedToSize:CGSizeMake(self.tableView.frame.size.width - (DEFAULT_MARGIN_LEFT + DEFAULT_MARGIN_RIGHT), 1000.0f)];
    
    return textSize.height + DEFAULT_MARGIN_TOP + DEFAULT_MARGIN_BOTTOM;
}

- (void)done:(id)sender {
    [self.presentingViewController dismissViewControllerAnimated:YES completion:NULL];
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
        cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:cellIdentifier];
        cell.textLabel.font = [[UTThemeManager sharedTheme]fontOfSize:16.0f];
        cell.textLabel.numberOfLines = 0;
    }
    cell.textLabel.text = command.resultString;
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end
