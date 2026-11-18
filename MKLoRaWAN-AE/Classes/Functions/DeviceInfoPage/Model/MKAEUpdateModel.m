#import "MKAEUpdateModel.h"

#import "MKAECentralManager.h"

@implementation MKAEUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKAECentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_ae_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKAECentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKAECentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_ae_centralDeallocNotification" object:nil];
}

@end
