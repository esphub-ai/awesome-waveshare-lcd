# Copyright Waveshare. Build the original non-touch board Test firmware.
# Upstream has no root license file. Component licenses remain in the source archive.
# https://files.waveshare.com/wiki/ESP32-S3-LCD-2.8B/ESP32-S3-LCD-2.8B-Demo.zip
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_test
        URL https://files.waveshare.com/wiki/ESP32-S3-LCD-2.8B/ESP32-S3-LCD-2.8B-Demo.zip
        URL_HASH SHA256=a2b5377b47e4d2fb462f5224b4ed40131194451d4e3e0472419daa8b105cdcbf
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_test)
    if(NOT waveshare_test_POPULATED)
        FetchContent_Populate(waveshare_test)
    endif()

    set(demo "${waveshare_test_SOURCE_DIR}/ESP-IDF/ESP32-S3-LCD-2.8B-Test/main")
    # LVGL 8.2's registry component omits the logo used by the factory UI.
    set(logo "${demo}/../components/lvgl__lvgl/demos/widgets/assets/img_lvgl_logo.c")
    set(sources
        "${logo}"
        "${demo}/main.c"
        "${demo}/EXIO/TCA9554PWR.c"
        "${demo}/LCD_Driver/ST7701S.c"
        "${demo}/LVGL_Driver/LVGL_Driver.c"
        "${demo}/I2C_Driver/I2C_Driver.c"
        "${demo}/PCF85063/PCF85063.c"
        "${demo}/QMI8658/QMI8658.c"
        "${demo}/SD_Card/SD_MMC.c"
        "${demo}/LVGL_UI/LVGL_Example.c"
        "${demo}/Wireless/Wireless.c"
        "${demo}/Buzzer/Buzzer.c"
        "${demo}/Button_Driver/multi_button.c"
        "${demo}/Button_Driver/Button_Driver.c"
        "${demo}/Simulated_Gesture/Simulated_Gesture.c"
        "${demo}/BAT_Driver/BAT_Driver.c")
    set(includes
        "${demo}/EXIO"
        "${demo}/LCD_Driver"
        "${demo}/LVGL_Driver"
        "${demo}/I2C_Driver"
        "${demo}/PCF85063"
        "${demo}/QMI8658"
        "${demo}/SD_Card"
        "${demo}/LVGL_UI"
        "${demo}/Wireless"
        "${demo}/Buzzer"
        "${demo}/BAT_Driver"
        "${demo}/Button_Driver"
        "${demo}/Simulated_Gesture"
        "${demo}/.")
    set_source_files_properties("${logo}" PROPERTIES COMPILE_DEFINITIONS "LV_USE_DEMO_WIDGETS=1")
    set_source_files_properties("${demo}/main.c"
        PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_factory_main")
endif()

idf_component_register(SRCS ${sources} PRIV_INCLUDE_DIRS ${includes}
    PRIV_REQUIRES eh_agent driver esp_lcd esp_adc esp_timer esp_wifi esp_event
                  esp_netif nvs_flash bt fatfs sdmmc spi_flash esp_psram)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    target_compile_options(${COMPONENT_LIB} PRIVATE -Wno-error=format
        -Wno-error=deprecated-declarations -Wno-error=unused-variable)
endif()
