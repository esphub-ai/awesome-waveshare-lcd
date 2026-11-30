# Waveshare factory firmware. No repository license file. Generated files carry their original NXP notices.
# https://github.com/waveshareteam/ESP32-S3-LCD-1.9/tree/0d79f909069ebe40ef653fd8fc2cc2485a771480/02_Example/ESP-IDF/08_FactoryProgram
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_src
        URL https://codeload.github.com/waveshareteam/ESP32-S3-LCD-1.9/tar.gz/0d79f909069ebe40ef653fd8fc2cc2485a771480
        URL_HASH SHA256=c8551446a1b7002810b8778550693e307003df5d98879978098e66b758029417
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_src)
    if(NOT waveshare_src_POPULATED)
        FetchContent_Populate(waveshare_src)
    endif()

    set(factory "${waveshare_src_SOURCE_DIR}/02_Example/ESP-IDF/08_FactoryProgram")
    set(components "${factory}/components")
    set(entry "${factory}/main/main.c")
    set_source_files_properties("${entry}" PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_guider_main")

    # GUI Guider's bundled LVGL fork contains the factory carousel widget.
    set(lvgl "${components}/lvgl")
    set(ui "${components}/ui_bsp")
    file(GLOB_RECURSE lvgl_sources "${lvgl}/src/*.c")
    file(GLOB_RECURSE ui_sources "${ui}/*.c")
    set(includes "${factory}/main" "${components}" "${lvgl}" "${lvgl}/demos"
        "${ui}/custom" "${ui}/generated" "${ui}/generated/guider_customer_fonts")
    set(sources "${entry}" ${lvgl_sources} ${ui_sources})
    foreach(bsp IN ITEMS adc_bsp ble_scan_bsp button_bsp i2c_bsp lcd_bl_pwm_bsp user_app esp_touch qmi8658c sd_card_bsp)
        file(GLOB bsp_sources "${components}/${bsp}/*.c" "${components}/${bsp}/*.cpp")
        list(APPEND sources ${bsp_sources})
        list(APPEND includes "${components}/${bsp}")
    endforeach()
endif()

idf_component_register(
    SRCS ${sources}
    PRIV_INCLUDE_DIRS "." ${includes}
    PRIV_REQUIRES bt driver esp_adc esp_event esp_lcd esp_netif esp_timer esp_wifi fatfs nvs_flash sdmmc
)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    target_compile_definitions(${COMPONENT_LIB} PRIVATE
        LV_CONF_INCLUDE_SIMPLE LV_LVGL_H_INCLUDE_SIMPLE WAVESHARE_WIDE=0)
    target_compile_options(${COMPONENT_LIB} PRIVATE
        -Wno-error=unused-function -Wno-error=unused-variable -Wno-error=unused-but-set-variable
        -Wno-error=deprecated-declarations)
endif()
