/*
 * Read or set the Caps Lock LED through the Linux LED class in sysfs.
 *
 * Usage: capslock_control          show the state of each Caps Lock LED
 *        sudo capslock_control 1   turn the LED on
 *        sudo capslock_control 0   turn the LED off
 *
 * The device name contains an input number that differs between machines
 * (for example input3::capslock), so the path is found with glob().
 */

#include <errno.h>
#include <glob.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define LED_PATTERN "/sys/class/leds/*capslock/brightness"

static int show_state(const char *path) {
    FILE *file = fopen(path, "r");
    int value;

    if (file == NULL || fscanf(file, "%d", &value) != 1) {
        fprintf(stderr, "Cannot read %s: %s\n", path, strerror(errno));
        if (file != NULL) fclose(file);
        return -1;
    }
    fclose(file);
    printf("%s: %s\n", path, value ? "on" : "off");
    return 0;
}

static int set_state(const char *path, const char *state) {
    FILE *file = fopen(path, "w");
    int failed;

    if (file == NULL) {
        fprintf(stderr, "Cannot write %s: %s\n", path, strerror(errno));
        return -1;
    }
    failed = fputs(state, file) == EOF;
    /* sysfs reports write errors when the buffer is flushed. */
    if (fclose(file) != 0) failed = 1;
    if (failed) {
        fprintf(stderr, "Cannot write %s: %s\n", path, strerror(errno));
        return -1;
    }
    return 0;
}

int main(int argc, char *argv[]) {
    glob_t leds;
    int status = EXIT_SUCCESS;

    if (argc > 2 || (argc == 2 && strcmp(argv[1], "0") != 0 && strcmp(argv[1], "1") != 0)) {
        fprintf(stderr, "Usage: %s [0|1]\n", argv[0]);
        return EXIT_FAILURE;
    }

    if (glob(LED_PATTERN, 0, NULL, &leds) != 0) {
        fprintf(stderr, "No Caps Lock LED found (%s)\n", LED_PATTERN);
        return EXIT_FAILURE;
    }

    for (size_t i = 0; i < leds.gl_pathc; i++) {
        if (argc == 2 && set_state(leds.gl_pathv[i], argv[1]) != 0) status = EXIT_FAILURE;
        if (show_state(leds.gl_pathv[i]) != 0) status = EXIT_FAILURE;
    }

    globfree(&leds);
    return status;
}
