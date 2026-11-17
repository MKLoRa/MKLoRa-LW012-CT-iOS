//
//  MKAELoRaAppSettingController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAELoRaAppSettingController.h"

#import "MKAELoRaAppSettingModel.h"

#import "MKAEMessageTypeController.h"

@implementation MKAELoRaAppSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAELoRaAppSettingModel alloc] init];
    }
    return self;
}

- (void)pushToMessageTypePage {
    MKAEMessageTypeController *vc = [[MKAEMessageTypeController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-AE", @"MKAELoRaAppSettingController", @"ae_slotSaveIcon.png") forState:UIControlStateNormal];
}

@end
