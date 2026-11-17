//
//  MKAELoRaController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAELoRaController.h"

#import "MKAELoRaPageModel.h"
#import "MKAELoRaAppSettingController.h"
#import "MKAELoRaSettingController.h"

@implementation MKAELoRaController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAELoRaPageModel alloc] init];
    }
    return self;
}

#pragma mark - super method

- (void)leftButtonMethod {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_ae_popToRootViewControllerNotification" object:nil];
}

#pragma mark - Subclass Override

- (void)pushToLoRaSettingPage {
    MKAELoRaSettingController *vc = [[MKAELoRaSettingController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPage {
    MKAELoRaAppSettingController *vc = [[MKAELoRaAppSettingController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
