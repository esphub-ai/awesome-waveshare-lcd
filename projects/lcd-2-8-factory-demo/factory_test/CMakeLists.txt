# Copyright Waveshare. Build the original non-touch board Test firmware.
# Upstream has no root license file. Component licenses remain in the source archive.
# https://github.com/waveshareteam/ESP32-S3-LCD-2.8/tree/da25c9420dbd0be8c6a05fc156b87316efd8c370/examples/esp-idf/ESP32-S3-LCD-2.8-Test
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_test
        URL https://codeload.github.com/waveshareteam/ESP32-S3-LCD-2.8/tar.gz/da25c9420dbd0be8c6a05fc156b87316efd8c370
        URL_HASH SHA256=b3309fc749de6b8cce3303e6113cabe9279ce696d4e8d5f2a2c1cbc0aeb6540a
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_test)
    if(NOT waveshare_test_POPULATED)
        FetchContent_Populate(waveshare_test)
    endif()

    set(demo "${waveshare_test_SOURCE_DIR}/examples/esp-idf/ESP32-S3-LCD-2.8-Test/main")
    set(sources
        "${demo}/main.c"
        "${demo}/Audio_Driver/PCM5101.c"
        "${demo}/LCD_Driver/Vernon_ST7789T/Vernon_ST7789T.c"
        "${demo}/LCD_Driver/ST7789.c"
        "${demo}/LVGL_Driver/LVGL_Driver.c"
        "${demo}/LVGL_UI/LVGL_Example.c"
        "${demo}/LVGL_UI/LVGL_Music.c"
        "${demo}/SD_Card/SD_MMC.c"
        "${demo}/I2C_Driver/I2C_Driver.c"
        "${demo}/PCF85063/PCF85063.c"
        "${demo}/QMI8658/QMI8658.c"
        "${demo}/BAT_Driver/BAT_Driver.c"
        "${demo}/Button_Driver/multi_button.c"
        "${demo}/Button_Driver/Button_Driver.c"
        "${demo}/Simulated_Gesture/Simulated_Gesture.c"
        "${demo}/PWR_Key/PWR_Key.c"
        "${demo}/Wireless/Wireless.c")
    set(includes
        "${demo}/Audio_Driver"
        "${demo}/LCD_Driver/Vernon_ST7789T"
        "${demo}/LCD_Driver"
        "${demo}/LVGL_Driver"
        "${demo}/LVGL_UI"
        "${demo}/SD_Card"
        "${demo}/I2C_Driver"
        "${demo}/PCF85063"
        "${demo}/QMI8658"
        "${demo}/BAT_Driver"
        "${demo}/Button_Driver"
        "${demo}/Simulated_Gesture"
        "${demo}/PWR_Key"
        "${demo}/Wireless"
        "${demo}/.")
    set_source_files_properties("${demo}/main.c"
        PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_factory_main")
endif()

idf_component_register(SRCS ${sources} PRIV_INCLUDE_DIRS ${includes}
    PRIV_REQUIRES eh_agent driver esp_lcd esp_adc esp_timer esp_wifi esp_event
                  esp_netif nvs_flash bt fatfs sdmmc spi_flash esp_psram unity)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    target_compile_options(${COMPONENT_LIB} PRIVATE -Wno-error=format
        -Wno-error=deprecated-declarations -Wno-error=unused-variable)
endif()
