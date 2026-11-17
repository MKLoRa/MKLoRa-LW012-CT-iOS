//
//  MKAEAboutController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAEAboutController.h"

#import "MKMacroDefines.h"

#import "MKAEAboutModel.h"

@implementation MKAEAboutController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAEAboutModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (UIImage *)aboutIconImage {
    return LOADICON(@"MKLoRaWAN-AE", @"MKAEAboutController", @"ae_aboutIcon.png");
}

- (UIImage *)bottomIconImage {
    return LOADICON(@"MKLoRaWAN-AE", @"MKAEAboutController", @"ae_aboutBottomIcon.png");
}

@end
