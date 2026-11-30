# Copyright Waveshare and Espressif. See the upstream repository's LICENSE and source headers.
include(FetchContent)
FetchContent_Declare(waveshare_brookesia
    URL https://codeload.github.com/waveshareteam/ESP32-S3-LCD-Driver-Board/tar.gz/e6713765bdb003ce2fc310b90626cab95d6dc2bc
    URL_HASH SHA256=21d252f1edb78fc05a1b5c9e947f3fffba0cbb57dc836026b6eb41fe9b5d6dd7
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${EH_PROJECT_DIR}/esphub.patch")
FetchContent_GetProperties(waveshare_brookesia)
if(NOT waveshare_brookesia_POPULATED)
    FetchContent_Populate(waveshare_brookesia)
endif()
set(demo "${waveshare_brookesia_SOURCE_DIR}/ESP32-S3-LCD-Driver-Board/ESP-IDF/03_esp-brookesia")
list(APPEND EXTRA_COMPONENT_DIRS "${demo}/components" "${demo}/waveshare_brookesia_demo")
set(EH_VENDOR_ENTRY_COMPONENT waveshare_brookesia_demo)
