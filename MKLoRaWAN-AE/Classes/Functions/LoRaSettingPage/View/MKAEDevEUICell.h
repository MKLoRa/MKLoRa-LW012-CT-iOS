//
//  MKAEDevEUICell.h
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2026/9/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAEDevEUICellModel : NSObject

@property (nonatomic, copy)NSString *devEUI;

@end

@interface MKAEDevEUICell : MKBaseCell

@property (nonatomic, strong)MKAEDevEUICellModel *dataModel;

+ (MKAEDevEUICell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
