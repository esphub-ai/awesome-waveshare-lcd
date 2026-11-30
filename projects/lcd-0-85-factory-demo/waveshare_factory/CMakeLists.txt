# Waveshare factory firmware, Apache-2.0 license.
# https://github.com/waveshareteam/ESP32-S3-LCD-0.85/tree/6fc190a0d5e89e4f4d5d5069c331311337f40f2e/example/ESP-IDF-5.5.1/01_factory/ESP32-S3-LCD-0.85
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_src
        URL https://codeload.github.com/waveshareteam/ESP32-S3-LCD-0.85/tar.gz/6fc190a0d5e89e4f4d5d5069c331311337f40f2e
        URL_HASH SHA256=69cf614398e7f9b6ad3ac0f78a857d4d86180c9912228474110f8c8cd08dd994
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_src)
    if(NOT waveshare_src_POPULATED)
        FetchContent_Populate(waveshare_src)
    endif()

    set(demo "${waveshare_src_SOURCE_DIR}/example/ESP-IDF-5.5.1/01_factory/ESP32-S3-LCD-0.85")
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
