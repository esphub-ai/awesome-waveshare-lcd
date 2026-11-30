# Copyright Waveshare. Upstream project: https://github.com/waveshareteam/ESP32-S3-DualEye-LCD-1.28/tree/51da43c777347a6667143b2fcc0493dc2244c7fc/examples/esp-idf/LCD_06_Music_Player
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_demo
        URL https://codeload.github.com/waveshareteam/ESP32-S3-DualEye-LCD-1.28/tar.gz/51da43c777347a6667143b2fcc0493dc2244c7fc
        URL_HASH SHA256=64c17d4ae6537bb4cf52f2c6c5bc6e40254b05a04f3cb472345415187edd8a84
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_demo)
    if(NOT waveshare_demo_POPULATED)
        FetchContent_Populate(waveshare_demo)
    endif()
    set(vendor_main "${waveshare_demo_SOURCE_DIR}/examples/esp-idf/LCD_06_Music_Player/main")
    set(sources
        "${vendor_main}/LCD_Driver/GC9A01A/GC9A01A.c"
        "${vendor_main}/Touch_Driver/CST816/CST816.c"
        "${vendor_main}/main.c"
        "${vendor_main}/LCD_Driver/LCD_Driver.c"
        "${vendor_main}/Touch_Driver/Touch_Driver.c"
        "${vendor_main}/Audio_Driver/Audio_Driver.c"
        "${vendor_main}/MIC_Driver/MIC_Speech.c"
        "${vendor_main}/LVGL_Driver/LVGL_Driver.c"
        "${vendor_main}/LVGL_UI/LVGL_Example.c"
        "${vendor_main}/LVGL_UI/LVGL_Eyes.c"
        "${vendor_main}/LVGL_UI/LVGL_Music.c"
        "${vendor_main}/SD_Card/SD_MMC.c"
        "${vendor_main}/I2C_Driver/I2C_Driver.c"
        "${vendor_main}/I2S_Driver/I2S_Driver.c"
        "${vendor_main}/BAT_Driver/BAT_Driver.c"
        "${vendor_main}/Wireless/Wireless.c"
        "${vendor_main}/Button_Driver/multi_button.c"
        "${vendor_main}/Button_Driver/Button_Driver.c"
        "${vendor_main}/Simulated_Gesture/Simulated_Gesture.c"
        "${vendor_main}/LVGL_UI/Eyes_Data/AA.c"
        "${vendor_main}/LVGL_UI/lv_fs_port.c")
    set(includes
        "${vendor_main}/."
        "${vendor_main}/Audio_Driver"
        "${vendor_main}/BAT_Driver"
        "${vendor_main}/Button_Driver"
        "${vendor_main}/I2C_Driver"
        "${vendor_main}/I2S_Driver"
        "${vendor_main}/LCD_Driver/GC9A01A"
        "${vendor_main}/Touch_Driver/CST816"
        "${vendor_main}/LCD_Driver"
        "${vendor_main}/LVGL_Driver"
        "${vendor_main}/LVGL_UI"
        "${vendor_main}/LVGL_UI/Eyes_Data"
        "${vendor_main}/MIC_Driver"
        "${vendor_main}/SD_Card"
        "${vendor_main}/Simulated_Gesture"
        "${vendor_main}/Touch_Driver"
        "${vendor_main}/Wireless")
    set_source_files_properties("${vendor_main}/main.c"
        PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_demo_main")
endif()

idf_component_register(SRCS ${sources} PRIV_INCLUDE_DIRS ${includes}
    PRIV_REQUIRES eh_agent driver esp_adc esp_lcd esp_timer esp_wifi esp_netif esp_event nvs_flash
                  fatfs sdmmc spi_flash bt)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    target_compile_definitions(${COMPONENT_LIB} PRIVATE CONFIG_WAVESHARE_1_28INCH_TOUCH_LCD=1 CONFIG_Round_LCD_screen=1 CONFIG_EXAMPLE_DISPLAY_ROTATION_90_DEGREE=1)
    target_compile_options(${COMPONENT_LIB} PRIVATE
        -Wno-error=unused-variable -Wno-error=unused-function
        -Wno-error=deprecated-declarations -Wno-error=format -Wno-error=format-truncation)
endif()
