# Copyright Waveshare. Generated UI files retain their upstream NXP notices.
# https://files.waveshare.com/wiki/ESP32-S3-LCD-1.3/ESP32-S3-LCD-1.3-Demo.zip
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_factory_program
        URL https://files.waveshare.com/wiki/ESP32-S3-LCD-1.3/ESP32-S3-LCD-1.3-Demo.zip
        URL_HASH SHA256=caf4ed698afdcf7d4658913258344b398da3c24e3d752733b626ac627766f168
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_factory_program)
    if(NOT waveshare_factory_program_POPULATED)
        FetchContent_Populate(waveshare_factory_program)
    endif()

    set(demo "${waveshare_factory_program_SOURCE_DIR}/ESP-IDF/03_FactoryProgram")
    set(components "${demo}/components")
    set(driver_sources
        "${components}/adc_bsp/adc_bsp.c"
        "${components}/app_bsp/app_bsp.c"
        "${components}/ble_scan_bsp/ble_scan_bsp.c"
        "${components}/i2c_bsp/i2c_bsp.c"
        "${components}/esp_touch/touch_bsp.c"
        "${components}/leds_bsp/leds_bsp.c"
        "${components}/qmi8658/qmi8658.c"
        "${components}/sd_card_bsp/sd_card_bsp.c")
    file(GLOB_RECURSE ui_sources "${components}/ui_bsp/*.c")
    set(include_dirs
        "${components}/adc_bsp"
        "${components}/app_bsp"
        "${components}/ble_scan_bsp"
        "${components}/i2c_bsp"
        "${components}/esp_touch"
        "${components}/leds_bsp"
        "${components}/qmi8658"
        "${components}/sd_card_bsp"
        "${components}/ui_bsp/custom"
        "${components}/ui_bsp/generated")
    set(factory_entry "${demo}/main/main.c")
    set_source_files_properties("${factory_entry}"
        PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_factory_main")
endif()

idf_component_register(SRCS ${factory_entry} ${driver_sources} ${ui_sources}
    PRIV_INCLUDE_DIRS ${include_dirs}
    PRIV_REQUIRES eh_agent driver esp_lcd esp_timer esp_adc bt fatfs sdmmc)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    target_compile_definitions(${COMPONENT_LIB} PRIVATE LV_LVGL_H_INCLUDE_SIMPLE)
    target_compile_options(${COMPONENT_LIB} PRIVATE -Wno-error=format
        -Wno-error=deprecated-declarations -Wno-error=unused-variable)
endif()
