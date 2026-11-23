//
//  MKAEAboutModel.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAEAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKAEAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW012-CT";
        self.appVersionLabel = @"APP Version:1.0.4";
        self.firmwareLabel = @"FW Version:V1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-AE", @"MKAEAboutModel", @"ae_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-AE", @"MKAEAboutModel", @"ae_aboutBottomIcon.png");
}

@end
