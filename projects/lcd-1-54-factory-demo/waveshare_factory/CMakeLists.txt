# Waveshare factory firmware, Apache-2.0 license.
# https://github.com/waveshareteam/ESP32-S3-Touch-LCD-1.54/tree/cf676aa6351b7580c79f6d50a1a296a68e149273/examples/ESP32-S3-LCD-1.54-demo/ESP-IDF-5.5.1/01_factory
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_src
        URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-LCD-1.54/tar.gz/cf676aa6351b7580c79f6d50a1a296a68e149273
        URL_HASH SHA256=bbde1b6f2d32d746eb7d05c2989557fb3c9a1fb26024dae7ca418ff00354c711
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_src)
    if(NOT waveshare_src_POPULATED)
        FetchContent_Populate(waveshare_src)
    endif()

    set(demo "${waveshare_src_SOURCE_DIR}/examples/ESP32-S3-LCD-1.54-demo/ESP-IDF-5.5.1/01_factory")
    set(entry "${demo}/main/main.c")
    file(GLOB_RECURSE bsp_sources "${demo}/components/esp_bsp/*.c")
    file(GLOB_RECURSE ui_sources "${demo}/components/lvgl_ui/*.c")
    set_source_files_properties("${entry}" PROPERTIES COMPILE_DEFINITIONS "app_main=waveshare_factory_main")
endif()

idf_component_register(
    SRCS ${entry} ${bsp_sources} ${ui_sources}
    PRIV_INCLUDE_DIRS "${demo}/components/esp_bsp" "${demo}/components/lvgl_ui"
    PRIV_REQUIRES driver esp_adc esp_event esp_lcd esp_netif esp_psram esp_wifi fatfs nvs_flash spi_flash
)

if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    target_compile_options(${COMPONENT_LIB} PRIVATE
        -Wno-error=unused-function -Wno-error=unused-variable -Wno-error=unused-but-set-variable
        -Wno-error=deprecated-declarations)
endif()
