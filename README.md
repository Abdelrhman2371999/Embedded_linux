# Embedded Linux Exercises

Small C programs and Bash scripts for practising Linux system programming and administration.

| Program | What it does |
|---|---|
| [`src/binary_search.c`](src/binary_search.c) | Binary search on a sorted array, with an overflow-safe midpoint |
| [`src/capslock_control.c`](src/capslock_control.c) | Reads and sets the Caps Lock LED through `/sys/class/leds` |
| [`scripts/create_user.sh`](scripts/create_user.sh) | Creates a group and a user with a random temporary password |
| [`scripts/setup_environment.sh`](scripts/setup_environment.sh) | Adds variables to `~/.bashrc`, with a backup |
| [`scripts/welcome_message.sh`](scripts/welcome_message.sh) | Prints host, kernel and architecture information |

## Build and run

```bash
git clone https://github.com/Abdelrhman2371999/Embedded_linux.git
cd Embedded_linux
make                                  # needs gcc and make

./build/binary_search
./build/capslock_control              # show the LED state
sudo ./build/capslock_control 1       # turn the LED on
```

The LED program needs a physical keyboard that the kernel exposes in `/sys/class/leds`. It changes only the light, not the Caps Lock state.

```bash
./scripts/welcome_message.sh
./scripts/setup_environment.sh
sudo ./scripts/create_user.sh student developers
```

`create_user.sh` writes to `/var/log/user_management.log`. The password is printed once and is never logged.

## License

[MIT](LICENSE)

---

[Abdelrhman Hamed](https://github.com/Abdelrhman2371999) · [LinkedIn](https://www.linkedin.com/in/abdelrhmanhamed/)
