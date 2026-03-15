#include <stdio.h>
#include "pico/stdlib.h"

int main() {
    stdio_init_all();
    sleep_ms(3000);

    while (true) {
        printf("hello from usb serial\n");
        sleep_ms(1000);
    }

    return 0;
}