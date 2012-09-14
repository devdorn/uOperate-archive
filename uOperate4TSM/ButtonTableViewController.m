//
//  ButtonTableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 12.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ButtonTableViewController.h"

// TODO: (Button) styling

@implementation ButtonTableViewController

- (id)initWithStyle:(UITableViewStyle)style {
    return [self initWithButtonTextList:nil];
}

- (id)initWithButtonTextList:(NSArray *)buttonTextList {
    self = [super initWithStyle:UITableViewStylePlain];
    if (self) {
        _buttonTextList = buttonTextList;
    }
    return self;
}

- (CGFloat)buttonHeight {
    return 44.0f;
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

    // and a nice block call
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
        button = [UIButton buttonWithType:UIButtonTypeRoundedRect];
        [button addTarget:self action:@selector(buttonClicked:) forControlEvents:UIControlEventTouchUpInside];
        button.frame = cell.frame;
        button.tag = tag;

        [cell addSubview:button];
    }

//    XLog(@"%@", NSStringFromCGRect(cell.frame));
    
    if (!button) {
        button = (UIButton *)[cell viewWithTag:tag];
    }

    [button setTitle:[self.buttonTextList objectAtIndex:indexPath.row]
            forState:UIControlStateNormal];
        
    return cell;
}

#pragma -
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    if (Common.isIPad) {
        return YES;
    }
    return interfaceOrientation == UIInterfaceOrientationPortrait;
}

@end
