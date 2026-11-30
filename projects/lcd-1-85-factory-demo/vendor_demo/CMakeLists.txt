# Copyright Waveshare. Upstream project: https://github.com/waveshareteam/ESP32-S3-LCD-1.85/tree/ab2d0dd6e939d30537dff43f2e8f0283e0b021c1/examples/esp-idf/ESP32-S3-LCD-1.85-Test
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_demo
        URL https://codeload.github.com/waveshareteam/ESP32-S3-LCD-1.85/tar.gz/ab2d0dd6e939d30537dff43f2e8f0283e0b021c1
        URL_HASH SHA256=0a62892ea508f8398ae74e534dad54f40730e49c7c826e113b156e894f03278b
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_demo)
    if(NOT waveshare_demo_POPULATED)
        FetchContent_Populate(waveshare_demo)
    endif()
    set(vendor_main "${waveshare_demo_SOURCE_DIR}/examples/esp-idf/ESP32-S3-LCD-1.85-Test/main")
    set(sources
        "${vendor_main}/main.c"
        "${vendor_main}/EXIO/TCA9554PWR.c"
        "${vendor_main}/Audio_Driver/PCM5101.c"
        "${vendor_main}/MIC_Driver/MIC_Speech.c"
        "${vendor_main}/LCD_Driver/esp_lcd_st77916/esp_lcd_st77916.c"
        "${vendor_main}/LCD_Driver/ST77916.c"
        "${vendor_main}/Simulated_Gesture/Simulated_Gesture.c"
        "${vendor_main}/LVGL_Driver/LVGL_Driver.c"
        "${vendor_main}/LVGL_UI/LVGL_Example.c"
        "${vendor_main}/LVGL_UI/LVGL_Music.c"
        "${vendor_main}/SD_Card/SD_MMC.c"
        "${vendor_main}/I2C_Driver/I2C_Driver.c"
        "${vendor_main}/PCF85063/PCF85063.c"
        "${vendor_main}/QMI8658/QMI8658.c"
        "${vendor_main}/BAT_Driver/BAT_Driver.c"
        "${vendor_main}/PWR_Key/PWR_Key.c"
        "${vendor_main}/Wireless/Wireless.c")
    set(includes
        "${vendor_main}/."
        "${vendor_main}/Audio_Driver"
        "${vendor_main}/BAT_Driver"
        "${vendor_main}/EXIO"
        "${vendor_main}/I2C_Driver"
        "${vendor_main}/LCD_Driver"
        "${vendor_main}/LCD_Driver/esp_lcd_st77916"
        "${vendor_main}/LVGL_Driver"
        "${vendor_main}/LVGL_UI"
        "${vendor_main}/MIC_Driver"
        "${vendor_main}/PCF85063"
        "${vendor_main}/PWR_Key"
        "${vendor_main}/QMI8658"
        "${vendor_main}/SD_Card"
        "${vendor_main}/Simulated_Gesture"
        "${vendor_main}/Wireless")
    set_source_files_properties("${vendor_main}/main.c"
        PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_demo_main")
endif()

idf_component_register(SRCS ${sources} PRIV_INCLUDE_DIRS ${includes}
    PRIV_REQUIRES eh_agent driver esp_adc esp_lcd esp_timer esp_wifi esp_netif esp_event nvs_flash
                  fatfs sdmmc spi_flash bt)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    target_compile_options(${COMPONENT_LIB} PRIVATE
        -Wno-error=unused-variable -Wno-error=unused-function
        -Wno-error=deprecated-declarations -Wno-error=format -Wno-error=format-truncation)
endif()
