# Official Waveshare ESP-IDF example:
# https://github.com/waveshareteam/ESP32-S3-Touch-LCD-5/tree/77252e5ebd2f1ff9b06e22d8693903c960652669/examples/ESP-IDF/09_lvgl_v9_demo
# Copyright Waveshare. Preserve original file copyright and license notices.
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_src
        URL https://codeload.github.com/waveshareteam/ESP32-S3-Touch-LCD-5/tar.gz/77252e5ebd2f1ff9b06e22d8693903c960652669
        URL_HASH SHA256=d9d78963c42dc92be73795c001d44b33956b7a829159296abb6d828292be4965
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_src)
    if(NOT waveshare_src_POPULATED)
        FetchContent_Populate(waveshare_src)
    endif()
    set(demo "${waveshare_src_SOURCE_DIR}/examples/ESP-IDF/09_lvgl_v9_demo")
    set(sources "${demo}/main/main.c" "${demo}/main/waveshare_demo.c" "${demo}/components/waveshare_rgb_lcd_port.c")
    set(includes "${demo}/main" "${demo}/components")
endif()

idf_component_register(SRCS ${sources} PRIV_INCLUDE_DIRS ${includes} PRIV_REQUIRES driver esp_lcd esp_timer)
