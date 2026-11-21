// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MKLoRaWAN-AE",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(name: "MKLoRaWAN-AESDK", targets: ["MKLoRaWAN-AESDK"]),
        .library(name: "MKLoRaWAN-AE", targets: ["MKLoRaWAN-AE"]),
    ],
    dependencies: [
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseModuleLibrary.git", from: "2.2.19"),
        .package(url: "https://github.com/ccgus/fmdb.git", from: "2.7.0"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseBleModule.git", from: "1.1.6"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKCustomUIModule.git", from: "2.1.17"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKFilterPagesModule.git", from: "0.0.19"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/LoRaCommonModule.git", from: "0.1.28"),
        .package(url: "git@120.27.8.241:MokoTest/MKIoTDM_iOS.git", from: "0.1.9"),
    ],
    targets: [
        .target(
            name: "MKLoRaWAN-AESDK",
            dependencies: ["MKBaseBleModule"],
            path: "MKLoRaWAN-AE/Classes/SDK",
            publicHeadersPath: ".",
            linkerSettings: [.linkedFramework("CoreBluetooth")]
        ),
        .target(
            name: "MKLoRaWAN-AE",
            dependencies: [
                "MKLoRaWAN-AESDK",
                "MKBaseBleModule",
                "MKBaseModuleLibrary",
                "MKCustomUIModule",
                .product(name: "FMDB", package: "fmdb"),
                "MKFilterPagesModule",
                .product(name: "MKLoRaCommonModule", package: "LoRaCommonModule"),
                .product(name: "MKIotDMApp", package: "mkiotdm_ios"),
            ],
            path: "MKLoRaWAN-AE",
            exclude: ["Classes/SDK"],
            sources: ["Classes"],
            resources: [.process("Assets")],
            cSettings: [
                .headerSearchPath("Classes/CTMediator"),
                .headerSearchPath("Classes/ConnectModule"),
                .headerSearchPath("Classes/SDK"),
                .headerSearchPath("Classes/Target"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/Controller"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/Model"),
                .headerSearchPath("Classes/Functions/BatteryConsumptionPage/View"),
                .headerSearchPath("Classes/Functions/BleFixPageModel"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Model"),
                .headerSearchPath("Classes/Functions/DeviceModePage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceModePage/Model"),
                .headerSearchPath("Classes/Functions/DeviceSettingPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceSettingPage/Model"),
                .headerSearchPath("Classes/Functions/FilterByRawDataPage/Controller"),
                .headerSearchPath("Classes/Functions/FilterByRawDataPage/Model"),
                .headerSearchPath("Classes/Functions/FilterByRawDataPage/Protocol"),
                .headerSearchPath("Classes/Functions/GeneralPage/Controller"),
                .headerSearchPath("Classes/Functions/GeneralPage/Model"),
                .headerSearchPath("Classes/Functions/IndicatorSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/IndicatorSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/LCGpsFixPage/Controller"),
                .headerSearchPath("Classes/Functions/LCGpsFixPage/Model"),
                .headerSearchPath("Classes/Functions/LoRaPage/Controller"),
                .headerSearchPath("Classes/Functions/LoRaPage/Model"),
                .headerSearchPath("Classes/Functions/MessageTypePage/Controller"),
                .headerSearchPath("Classes/Functions/MessageTypePage/Model"),
                .headerSearchPath("Classes/Functions/OnOffSettingsPage/Controller"),
                .headerSearchPath("Classes/Functions/OnOffSettingsPage/Model"),
                .headerSearchPath("Classes/Functions/PositionPage/Controller"),
                .headerSearchPath("Classes/Functions/PositionPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/View"),
                .headerSearchPath("Classes/Functions/SelftestPage/Controller"),
                .headerSearchPath("Classes/Functions/SelftestPage/Model"),
                .headerSearchPath("Classes/Functions/SelftestPage/View"),
                .headerSearchPath("Classes/Functions/SynDataPage/Controller"),
                .headerSearchPath("Classes/Functions/SynDataPage/View"),
                .headerSearchPath("Classes/Functions/TabBarPage/Controller"),
                .headerSearchPath("Classes/Functions/TamperAlarmPage/Controller"),
                .headerSearchPath("Classes/Functions/TamperAlarmPage/Model"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        )
    ]
)
