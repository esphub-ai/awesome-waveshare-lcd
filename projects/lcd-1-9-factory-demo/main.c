#include "eh_agent.h"
#include "esp_err.h"

void waveshare_guider_main(void);

void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());
    // The factory UI scans for nearby APs while EspHub manages the station.
    ESP_ERROR_CHECK(eh_manage_wifi());
    waveshare_guider_main();
}
