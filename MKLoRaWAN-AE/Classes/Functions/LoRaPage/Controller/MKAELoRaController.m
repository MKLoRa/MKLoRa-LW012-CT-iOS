//
//  MKAELoRaController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAELoRaController.h"

#import "MKAELoRaPageModel.h"
#import "MKLoRaApplicationController.h"
#import "MKLoRaFullSettingController.h"

#import "MKAELoRaAppSettingModel.h"
#import "MKAELoRaSettingModel.h"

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
    MKLoRaFullSettingController *vc = [[MKLoRaFullSettingController alloc] initWithProtocol:[[MKAELoRaSettingModel alloc] init]];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPage {
    MKLoRaApplicationController *vc = [[MKLoRaApplicationController alloc] init];
    vc.protocol = [[MKAELoRaAppSettingModel alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
