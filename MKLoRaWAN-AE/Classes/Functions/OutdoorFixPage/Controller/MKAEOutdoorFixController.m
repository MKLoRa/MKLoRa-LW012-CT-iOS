//
//  MKAEOutdoorFixController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/5.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import "MKAEOutdoorFixController.h"

#import "MKAEOutdoorFixModel.h"

@implementation MKAEOutdoorFixController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAEOutdoorFixModel alloc] init];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-AE", @"MKAEOutdoorFixController", @"ae_slotSaveIcon@2x.png") forState:UIControlStateNormal];
}

@end
