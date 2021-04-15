# MISC

## Setting up coding environment

### Pseudo Environment

1. To mimic serial port
    - Package

        ```bash
        sudo apt install socat
        socat -d -d pty,raw,echo=0 pty,raw,echo=0
        ```

    - Sample test

        ```bash
        # Terminal 1
        socat -d -d pty,raw,echo=0 pty,raw,echo=0
        # Terminal 2
        cat < /dev/pts/2
        # Terminal 3
        echo "Test2" > /dev/pts/2
        ```

## Troubleshooting

### Terminal

1. Do not pass hex values as parameters (args) to application, *atoi* cannot translate string -> hex -> int. Instead pass integer value of hex.
2. If you convert byte array to string, there is a data loss which can occur.