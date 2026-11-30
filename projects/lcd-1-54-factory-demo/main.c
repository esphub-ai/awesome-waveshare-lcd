#include "eh_agent.h"
#include "esp_err.h"

void waveshare_factory_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    // The factory Wi-Fi tile only scans. The SDK manages saved STA networks.
    ESP_ERROR_CHECK(eh_manage_wifi());
    waveshare_factory_main();
}
