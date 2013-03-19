//
//  ServerScript.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerScript.h"
#import "KeyLabelValue.h"
#import "OperationItemActionsReader.h"
#import "OperationItemAction.h"
#import "ServerScriptCommand.h"

@implementation ServerScript

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeServerScript;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"scriptName" andLabel:@"Name"], nil];

    return result;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version {
    
    OperationItemActionsReader *reader = [[OperationItemActionsReader alloc] initWithOperationItemType:ServerScript.operationItemTypeForClass andOperationItems:operationItems];
    
    NSArray *result = [reader operationItemActionsForSoftwareVersion:version];
    
    OperationItemAction *defineAction = [OperationItemActionsReader operationItemActionForName:@"DEFine SCRipt"                                                                                                    inArray:result];
    
    OperationItemAction *updateAction = [OperationItemActionsReader operationItemActionForName:@"UPDate SCRipt"                                                                                                    inArray:result];
    
    OperationItemAction *copyAction = [OperationItemActionsReader operationItemActionForName:@"COPy SCRipt"                                                                                                    inArray:result];
    
    OperationItemAction *renameAction = [OperationItemActionsReader operationItemActionForName:@"REName SCRipt"                                                                                                    inArray:result];

    OperationItemAction *runAction = [OperationItemActionsReader operationItemActionForName:@"RUn"                                                                                                    inArray:result];
    
    if (operationItems.count == 0) {
        //
        // only "Define" - Action!
        //
        [OperationItemActionsReader hideOperationItemActions:result exceptName:defineAction.name];
    } else {
        defineAction.hidden = YES;
    }
    
    updateAction.hidden = (operationItems.count != 1);
    copyAction.hidden = (operationItems.count != 1);
    renameAction.hidden = (operationItems.count != 1);
    runAction.hidden = (operationItems.count != 1);
    
    // only enabled actions
    result = [result filteredArrayUsingPredicate:HIDDEN_PREDICATE];
    
    return result;
}

- (NSString *)title {
    return self.scriptName;
}

- (NSString *)scriptCommandsAsText {
    NSMutableString *result = [[NSMutableString alloc]init];
    if (self.serverScriptCommands.count) {
        int counter = 0;
        
        for (ServerScriptCommand *cmd in self.serverScriptCommands) {
            counter++;
            if (counter == self.serverScriptCommands.count) {
                // last row
                [result appendFormat:@"%@", cmd.command];
            } else {
                [result appendFormat:@"%@\n", cmd.command];
            }
        }
        return result;
    }
    return nil;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    NSString *result = nil;
    // not define
    if (operationItemAction.identifier != 40201) {
        result = self.scriptName;
    }
    
    return result;
}

- (NSArray *)customExecutionCommandsForAction:(OperationItemAction *)operationItemAction {
    NSMutableArray *result;
    
    // update
    if (operationItemAction.identifier == 40202) {
        result = [[NSMutableArray alloc] init];
        
        NSString *description = [operationItemAction operationItemActionParameterForName:@"DESCription"].content;
        NSString *command = [operationItemAction operationItemActionParameterForName:@"command_line"].content;
        
        NSArray *commandLines;
        
        if (command) {
            // get rid of whitespace lines
            /*NSArray *rawCommandLines = [command componentsSeparatedByString:@"\n"];
            NSMutableArray *commandLineWoSpace = [[NSMutableArray alloc] init];
            for (NSString *line in rawCommandLines) {
                NSString *newLine = [line stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
                if (newLine.length) {
                    [commandLineWoSpace addObject:newLine];
                }
            }
            commandLines = [[NSArray alloc] initWithArray:commandLineWoSpace];*/

            commandLines = [command componentsSeparatedByString:@"\n"];
        }
        
        // command is mandatory!
        if (commandLines.count == 0) {
            return result;
        }

        NSString *updateString = [NSString stringWithFormat:@"UPDate SCRIpt %@", self.scriptName];
        
        NSString *descriptionUpdate = @"";
        
        for (int i = 0; i < commandLines.count; i++) {
            // only the fist command for description update
            if (description && i == 0) {
                if (![description isEqualToString:self.scriptDescription]) {
                    descriptionUpdate = [NSString stringWithFormat:@" DESCription=%@", [Common stringWithSpacesQuoted:description]];
                }
            }
            
            if (i <= self.serverScriptCommands.count -1) {
                ServerScriptCommand *cmd = [self.serverScriptCommands objectAtIndex:i];
                if (cmd.lineNumber > 0) {
                    NSString *newCommand = [commandLines objectAtIndex:i];
                    if (![newCommand isEqualToString:cmd.command]) {
                        NSString *trimmed = [newCommand stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
                        if (trimmed.length == 0) {
                            newCommand = @"\"  \"";
                        } else {
                            newCommand = [Common stringWithSpacesQuoted:newCommand];
                        }

                        // no equal == update
                        [result addObject:[NSString stringWithFormat:@"%@ %@ Line=%03d%@",
                                           updateString,
                                           newCommand,
                                           cmd.lineNumber, descriptionUpdate]];
                    }
                }
            } else {
                // append 
                NSString *newCommand  = [commandLines objectAtIndex:i];
                NSString *trimmed = [newCommand stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
                if (trimmed.length == 0) {
                    newCommand = @"\"  \"";
                } else {
                   newCommand = [Common stringWithSpacesQuoted:newCommand];
                }
                
//               let the system add the line numbers for us
                [result addObject:[NSString stringWithFormat:@"%@ %@%@",
                                   updateString,
                                   newCommand,
                                   descriptionUpdate]];
            }
        }
        
        // something to delete?
        int linesToDelete = self.serverScriptCommands.count - commandLines.count;
        for (int i = 0; i < linesToDelete; i++) {
            ServerScriptCommand *cmd = [self.serverScriptCommands
                                        objectAtIndex:self.serverScriptCommands.count - (i +1)];
            if (cmd.lineNumber > 0) {
                [result addObject:[NSString stringWithFormat:@"DELete SCRIpt %@ Line=%03d",
                                   self.scriptName, cmd.lineNumber]];
            }

//            XLog(@"DELete SCRIpt %@ Line=%03d", self.scriptName, cmd.lineNumber);
        }
        
        // no lines only description update
        if (!result.count && descriptionUpdate.length) {
            [result addObject:[updateString stringByAppendingString:descriptionUpdate]];
        }
    }
    
    return result;
}

+ (NSArray *)customExecutionCommandsForDefineAction:(OperationItemAction *)operationItemAction {
    NSMutableArray *result;
    if (operationItemAction.identifier != 40201) {
        return result;
    }
    
    result = [[NSMutableArray alloc] init];

    NSString *scriptName = [operationItemAction operationItemActionParameterForName:@"script_name"].content;
    NSString *description = [operationItemAction operationItemActionParameterForName:@"DESCription"].content;
    NSString *command = [operationItemAction operationItemActionParameterForName:@"command_line"].content;
    
    NSArray *commandLines;
    
    if (command) {
        commandLines = [command componentsSeparatedByString:@"\n"];
    }
    
    // command is mandatory!
    if (commandLines.count == 0) {
        return result;
    }
    
    // first define
    NSString *defineString = [NSString stringWithFormat:@"DEFine SCRIpt %@", scriptName];
    
    // first line define, then update!
    defineString = [defineString stringByAppendingFormat:@" %@ Line=001", [Common stringWithSpacesQuoted:commandLines[0]]];
    
    if (description.length) {
        defineString = [defineString stringByAppendingFormat:@" DESCription=%@", [Common stringWithSpacesQuoted:description]];
    }
    
    [result addObject:defineString];
    
    
    // now update
    NSString *updateString = [NSString stringWithFormat:@"UPDate SCRIpt %@", scriptName];
    for (int i = 1; i < commandLines.count; i++) {
        NSString *newCommand  = [commandLines objectAtIndex:i];
        NSString *trimmed = [newCommand stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if (trimmed.length == 0) {
            newCommand = @"\"  \"";
        } else {
            newCommand = [Common stringWithSpacesQuoted:newCommand];
        }
        
        // let the system add the line numbers for us
        [result addObject:[NSString stringWithFormat:@"%@ %@",
                           updateString,
                           newCommand]];
    }
    
    return result;
}

- (OperationItemType)operationItemType {
    return [ServerScript operationItemTypeForClass];
}

- (NSArray *)labelValueListFromObject {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Name" andValue:self.scriptName],
                              [[KeyLabelValue alloc]initWithLabel:@"Description" andValue:self.scriptDescription],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              [[KeyLabelValue alloc]initWithLabel:@"Profil" andValue:self.profile],
                              nil];
    
    return result;
}

@end
