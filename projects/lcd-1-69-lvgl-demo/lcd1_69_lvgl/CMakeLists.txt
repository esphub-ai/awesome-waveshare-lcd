# Official Waveshare ESP-IDF example:
# https://github.com/waveshareteam/ESP32-S3-Touch-LCD-1.69/tree/f24f10d53d4cff5c2e2ac47a2e23da39a82454a6/examples/esp-idf/02_ESP_IDF_ST7789_LVGL
# Copyright Waveshare. Preserve original file copyright and license notices.
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_src
        URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-LCD-1.69/tar.gz/f24f10d53d4cff5c2e2ac47a2e23da39a82454a6
        URL_HASH SHA256=359b13b02acd3581224de9e3d3928e127498e3d12f0061bcc127bd18131c5a54
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_src)
    if(NOT waveshare_src_POPULATED)
        FetchContent_Populate(waveshare_src)
    endif()
    set(demo "${waveshare_src_SOURCE_DIR}/examples/esp-idf/02_ESP_IDF_ST7789_LVGL")
    set(sources "${demo}/main/main.c" "${demo}/main/waveshare_demo.c")
    set(includes "${demo}/main")
endif()

idf_component_register(SRCS ${sources} PRIV_INCLUDE_DIRS ${includes} PRIV_REQUIRES driver esp_lcd esp_timer)
