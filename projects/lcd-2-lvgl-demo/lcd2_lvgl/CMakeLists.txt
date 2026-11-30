# Official Waveshare ESP-IDF example:
# https://github.com/waveshareteam/ESP32-S3-LCD-2/tree/f14e531459be068542671a669f3e87072d50824d/examples/esp-idf/06_lvgl_example
# Copyright Waveshare. No repository-level license file upstream.
if(NOT CMAKE_BUILD_EARLY_EXPANSION)
    include(FetchContent)
    FetchContent_Declare(waveshare_src
        URL https://codeload.github.com/waveshareteam/ESP32-S3-LCD-2/tar.gz/f14e531459be068542671a669f3e87072d50824d
        URL_HASH SHA256=f470b2bd4c85ae05d4996674943b7bbc240876ed42a2b4fc3a5d753bc000e42a
        PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
    FetchContent_GetProperties(waveshare_src)
    if(NOT waveshare_src_POPULATED)
        FetchContent_Populate(waveshare_src)
    endif()
    set(demo "${waveshare_src_SOURCE_DIR}/examples/esp-idf/06_lvgl_example")
    set(sources "${demo}/main/main.c" "${demo}/main/waveshare_demo.c")
    set(includes "${demo}/main")
endif()

idf_component_register(SRCS ${sources} PRIV_INCLUDE_DIRS ${includes} PRIV_REQUIRES driver esp_lcd esp_timer)
