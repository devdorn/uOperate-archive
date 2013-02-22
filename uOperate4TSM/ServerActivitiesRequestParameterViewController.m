//
//  ServerActivitiesRequestParameterViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerActivitiesRequestParameterViewController.h"
#import "BaseFormFieldCell.h"

#define kPermanentParameterValue @"PERManent"

@interface ServerActivitiesRequestParameterViewController (){
    BOOL _frameHackProcessed;
}

@end

@implementation ServerActivitiesRequestParameterViewController

- (id)initWithRequest:(ServerActivity *)request requestCommandType:(RequestCommandType)requestCommandType andIndexPath:(NSIndexPath *)indexPath{
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        self.currentRequest = request;
        self.currentRequestCommandType = requestCommandType;
        self.currentIndexPath = indexPath;
        
        self.title = @"Parameter";
        
        self.cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel
                                                                          target:self
                                                                          action:@selector(cancel:)];
        [[self navigationItem] setLeftBarButtonItem:self.cancelButton animated:YES];
        
        self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                        target:self
                                                                        action:@selector(done:)];
        
        [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:self.doneButton, nil]
                                             animated:YES];

    }
    return self;
}

- (void)viewWillLayoutSubviews {
    if (!_frameHackProcessed) {
        _frameHackProcessed = YES;
        if (Common.isIPad) {
            // Hack: no idea, why the view ist always resizing in popOver!
            if (self.presentingViewController) {
                self.view.frame = self.presentingViewController.view.frame;
            }
            
        }
        self.contentSizeForViewInPopover = self.view.frame.size;
    }
    
    [super viewWillLayoutSubviews];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    // we need to know when taped outside
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(tapOut:)
                                                 name:NOTIFICATION_GLOBAL_TAP
                                               object:self.view.window];
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)tapOut:(NSNotification *)notification {
    UIGestureRecognizer *gestureRecognizer =  [[notification userInfo] objectForKey:kGlobalGestureRecognizer];
    CGPoint point = [gestureRecognizer locationInView:self.view];
    
    UIView *hitView = [self.view hitTest:point withEvent:nil];
    
    if([hitView isKindOfClass:[UIResponder class]]
       && [hitView canBecomeFirstResponder]) {
        [hitView becomeFirstResponder];
    } else {
        // last chance (mybe we hit test left / or right view of Textviews
        if (![hitView.superview isKindOfClass:[UITextField class]]) {
            [self.view endEditing:YES];
        }
    }
}

- (void)doneWithBool:(BOOL)done {
    NSString *command;
    if (done) {
        if (self.currentRequestCommandType == RequestCommandTypeCancel) {
            command = [NSString stringWithFormat:@"CANcel REQuest %@%@",
                       self.currentRequest.activityId,
                       (self.isCancelPermanent) ? @" PERManent" : @""] ;
        } else {
            //REPLY request_number LABEL=volume_label
            command = [NSString stringWithFormat:@"REPLY REQuest %@%@",
                       self.currentRequest.activityId,
                       (self.volumeLabel.length) ?
                       [NSString stringWithFormat:@" LABEL=%@", [Common stringWithSpacesQuoted:self.volumeLabel]] : @""] ;
        }
    }
    
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(ServerActivitiesRequestParameterViewControllerDelegate)]) {
        [self.delegate commandForCurrentRequest:command atIndexPath:self.currentIndexPath];
    }
}

- (void)cancel:(id)sender {
    [self doneWithBool:NO];
}

- (void)done:(id)sender {
    [self doneWithBool:YES];
}

#pragma mark - FormField Delegate
- (void)saveTextInputFromTextField:(UITextField *)textField {
    self.volumeLabel = textField.text;
    [[self view] endEditing:YES];
}

- (BOOL)textFieldShouldReturn:(BaseFormFieldCell *)baseFormFieldCell {
    UITextField *textField = baseFormFieldCell.textField;
    [self saveTextInputFromTextField:textField];
    
    return YES;
}


#pragma TableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    BaseCell *cell;
    
    if (self.currentRequestCommandType == RequestCommandTypeCancel) {
        static NSString *permanentCellIdentifier = @"permanentCell";
        cell = [tableView dequeueReusableCellWithIdentifier:permanentCellIdentifier];
        if (!cell) {
            cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:permanentCellIdentifier];
        }
        cell.accessoryType = UITableViewCellAccessoryNone;
        cell.textLabel.text = kPermanentParameterValue;
    } else {
        static NSString *volumeCellIdentifier = @"VolumeLabelCell";
        
        UITextField *textField;
        NSInteger tag = 150471;
        BaseFormFieldCell *formFieldCell = [tableView dequeueReusableCellWithIdentifier:volumeCellIdentifier];
        if (!formFieldCell) {
            NSString *formFieldNibName = @"FormFieldCell";
            UINib *nib = [UINib nibWithNibName:formFieldNibName bundle:nil];
            [[self tableView] registerNib:nib forCellReuseIdentifier:formFieldNibName];
            formFieldCell = [[self tableView] dequeueReusableCellWithIdentifier:formFieldNibName];
            formFieldCell.delegate = self;
            formFieldCell.label.text = @"Volume label";

            textField = formFieldCell.textField;
            textField.placeholder = NOTSET_STRING;
            [cell.contentView addSubview:textField];
            
        } else {
            textField = (UITextField *)[cell viewWithTag:tag];
        }
        
        cell = formFieldCell;
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.currentRequestCommandType == RequestCommandTypeCancel) {
        [self selectTableViewCellForCurrentItem:kPermanentParameterValue
                        forMaxiumSelectionCount:1 atIndexPath:indexPath];
        self.cancelPermanent = ([self.selectedItems indexOfObject:kPermanentParameterValue] != NSNotFound);
    } else {
        [tableView deselectRowAtIndexPath:indexPath animated:NO];
    }
}

- (void)dealloc {
    self.delegate = nil;
}

@end
