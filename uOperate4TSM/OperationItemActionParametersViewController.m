//
//  OperationItemActionParametersViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParametersViewController.h"
#import "OperationItemAction.h"

#define kObserverKeyPath @"_changedActionProperties"

@implementation OperationItemActionParametersViewController
@synthesize delegate = _delegate;
@synthesize actionParameters = _actionParameters;

- (id)initWithActionParameters:(NSArray *)actionParameters {
    self = [super init];
    if (self) {
        [self setActionParameters:actionParameters];
        _changedActionParameters = [NSMutableArray array];
        
        _cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel 
                                                                                      target:self 
                                                                                      action:@selector(cancel:)];
        [[self navigationItem] setLeftBarButtonItem:_cancelButton];
        
        _doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone 
                                                                                    target:self 
                                                                                    action:@selector(done:)];
        [_doneButton setEnabled:NO];
        [[self navigationItem] setRightBarButtonItem:_doneButton];
        
        [self addObserver:self
                forKeyPath:kObserverKeyPath
                   options:(NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld)
                   context:NULL];
    }
    return self;
}

- (id)init {
    return [self initWithActionParameters:[NSArray array]];
}

- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary *)change context:(void *)context {
    XLog(@"%@", NSStringFromSelector(_cmd));
    //XLog(@"it changed form %@ to %@", [change objectForKey:NSKeyValueChangeOldKey], [change objectForKey:NSKeyValueChangeNewKey]);
    
    if ((NSKeyValueChange)[change objectForKey:NSKeyValueChangeKindKey] == NSKeyValueChangeInsertion) {
        // do something
    } else if ((NSKeyValueChange)[change objectForKey:NSKeyValueChangeKindKey] == NSKeyValueChangeRemoval) {
        // do something
    }
    
//    for (id key in change) {
//        XLog(@"%@ = %@", key, [change objectForKey:key]);
//    }
    
    [self validateInput];
}

- (void)cancel:(id)sender {
    if ([self delegate]) {
        [[self delegate] actionParametersViewController:self didChangeParameters:nil];
    }
}

- (void)done:(id)sender {
    if ([self delegate]) {
        [[self delegate] actionParametersViewController:self didChangeParameters:_changedActionParameters];
    }
}

- (void)buttonTaped:(id)sender {
    // TBD DUMMY!
    
    XLog(@"%@", NSStringFromSelector(_cmd));

    NSString *changedObject = [[self actionParameters] objectAtIndex:0];
    changedObject = [changedObject stringByAppendingString:@"Changed!"];
    
    // Only this way kvo gets kicked!
    [[self mutableArrayValueForKey:kObserverKeyPath] addObject:changedObject];
}

- (void)buttonRemoveTaped:(id)sender {
    // TBD DUMMY!
    XLog(@"%@", NSStringFromSelector(_cmd));
    
    if ([_changedActionParameters count] > 0) {
        NSString *changedObject = [_changedActionParameters objectAtIndex:0];
        
        // Only this way kvo gets kicked!
        [[self mutableArrayValueForKey:kObserverKeyPath] removeObject:changedObject];
    }
}

- (void)validateInput {
//    XLog(@"%@", NSStringFromSelector(_cmd));
    // Do validation
    if ([_changedActionParameters count] > 0
        && [[self delegate] actionParametersViewController:self 
                        canAcceptValuesOfActionsParameters:_changedActionParameters]) {
        [_doneButton setEnabled:YES];
    } else {
        [_doneButton setEnabled:NO];
    }
}

- (void)loadView {
    [super loadView];
    // TBD Dummy!!!
    [[self view] setBackgroundColor:[UIColor whiteColor]];
    
    NSMutableString *text = [[NSMutableString alloc] init];
    for (id obj in [self actionParameters]) {
        [text appendFormat:@"%@\n", obj];
    }

    UITextView *textView = [[UITextView alloc] initWithFrame:CGRectMake(0, 0, 100, 60)];
    [textView setText:text];
    [textView setScrollEnabled:YES];
    [[self view] addSubview:textView];

    UIButton *btn = [UIButton buttonWithType:UIButtonTypeRoundedRect];
    [btn setFrame:CGRectMake(20, 100, 100, 44)];

    [btn setTitle:@"Hit ME!" forState:UIControlStateNormal];
    [btn addTarget:self action:@selector(buttonTaped:) forControlEvents:UIControlEventTouchUpInside];
    [[self view] addSubview:btn];
    
    UIButton *btn2 = [UIButton buttonWithType:UIButtonTypeRoundedRect];
    [btn2 setFrame:CGRectMake(20, 150, 100, 44)];
    
    [btn2 setTitle:@"Remove ME!" forState:UIControlStateNormal];
    [btn2 addTarget:self action:@selector(buttonRemoveTaped:) forControlEvents:UIControlEventTouchUpInside];
    [[self view] addSubview:btn2];
}


-(void)dealloc {
    _delegate = nil;
    [self removeObserver:self forKeyPath:kObserverKeyPath];
}

@end
