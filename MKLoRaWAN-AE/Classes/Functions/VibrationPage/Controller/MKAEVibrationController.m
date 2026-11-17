//
//  MKAEVibrationController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAEVibrationController.h"

#import "MKAEVibrationDataModel.h"

@implementation MKAEVibrationController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAEVibrationDataModel alloc] init];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-AE", @"MKAEVibrationController", @"ae_slotSaveIcon.png") forState:UIControlStateNormal];
}

@end
