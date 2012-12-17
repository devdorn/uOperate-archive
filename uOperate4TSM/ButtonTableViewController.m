//
//  ButtonTableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 12.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ButtonTableViewController.h"
#import "UIView+Positioning.h"

#define MARGIN_HEIGHT 37.0f
#define WIDTH 300.0f

@implementation ButtonTableViewController

- (id)init {
    return [self initWithButtonTextList:[[NSMutableArray alloc] init]];
}

- (id)initWithStyle:(UITableViewStyle)style {
    return [self init];
}

- (id)initWithButtonTextList:(NSArray *)buttonTextList {
    self = [super initWithStyle:UITableViewStylePlain];
    if (self) {
        self.width = WIDTH;
        self.buttonTextList = buttonTextList;
        self.tableView.bounces = NO;
        self.tableView.rowHeight = self.cellHeight;
        self.tableView.backgroundColor = [[UTThemeManager sharedTheme]backgroundColorButtonTable];
        self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        
        [self resizeView];
    }
    return self;
}

- (void)resizeView {
    CGFloat height = (self.buttonTextList.count * self.cellHeight) + MARGIN_HEIGHT;
    self.view.frame = CGRectMake(0, 0, self.width, MAX(height, self.cellHeight));
    if (self.onDidResized) {
        self.onDidResized (self, self.view.frame);
    }
}

- (CGFloat)cellHeight {
    return 50.0f;
}

- (void)setWidth:(CGFloat)width {
    _width = width;
    [self resizeView];
}

#pragma mark - Table view data source

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.buttonTextList.count;
}

- (void)buttonClicked:(id)sender {
    // get the index of the button
    UIButton *senderButton = (UIButton *)sender;
    UITableViewCell *buttonCell = (UITableViewCell *)[senderButton superview];
    NSIndexPath* path = [self.tableView indexPathForCell:buttonCell];
    assert(path != nil);
    
    NSInteger row = [path row];

    if (self.onDidClickedButton) {
        self.onDidClickedButton (self, row);
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *CellIdentifier = @"Cell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];

    UIButton *button;
    int tag = 150471;
    
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        button = [UIButton buttonWithType:UIButtonTypeCustom];
        [button addTarget:self action:@selector(buttonClicked:) forControlEvents:UIControlEventTouchUpInside];
        CGRect frame= cell.frame;
        button.frame = CGRectMake(frame.origin.x + 5.0f, frame.origin.y, frame.size.width -10.0f, 40.0f);
        button.tag = tag;
        button.titleLabel.font = [[UTThemeManager sharedTheme] boldFontOfSize:20.0f];
        [button centerVerticallyInRect:frame];
        [cell  addSubview:button];
    }
    
    if (!button) {
        button = (UIButton *)[cell viewWithTag:tag];
    }

    [button setTitle:[self.buttonTextList objectAtIndex:indexPath.row]
            forState:UIControlStateNormal];
        
    return cell;
}

#pragma -
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    return YES;
}
@end
