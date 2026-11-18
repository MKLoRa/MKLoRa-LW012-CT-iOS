//
//  MKAEDeviceInfoController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAEDeviceInfoController.h"

#import "MKAEDeviceInfoModel.h"

#import "MKLoRaUpdateController.h"
#import "MKAEUpdateModel.h"
#import "MKAESelftestController.h"
#import "MKLoRaDebuggerController.h"
#import "MKAEDebuggerModel.h"
#import "MKAEBatteryConsumptionController.h"

@interface MKAEDeviceInfoController ()<UITableViewDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKAEDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAEDeviceInfoModel alloc] init];
    }
    return self;
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1 && indexPath.row == 0) {
        //DFU
        MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
        MKAEUpdateModel *updateModel = [[MKAEUpdateModel alloc] init];
        vc.protocol = updateModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 5 && indexPath.row == 0) {
        //Battery Consumption Information
        MKAEBatteryConsumptionController *vc = [[MKAEBatteryConsumptionController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 6 && indexPath.row == 0) {
        //Debugger Mode
        MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
        MKAEDebuggerModel *debuggerModel = [[MKAEDebuggerModel alloc] init];
        debuggerModel.macAddress = self.protocol.macAddress;
        vc.protocol = debuggerModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - event method
- (void)handleTripleTap {
    MKAESelftestController *vc = [[MKAESelftestController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
