# Raspberry Pi

## Additional packages
```bash
sudo apt-get install wiringpi
```

## Compiling
```bash
g++ -o output files.cpp -lwiringPi
```

## Setting up Pi

### Installation media

1. Install Raspberry Imager.
2. Download Navio Image.
3. Flash Raspbian OS Lite.
<!-- 4. Flash Navio Image. -->
4. Flash Ubuntu Server 20.04.2
5. Mount SD card on your desktop and create an empty file named ssh in boot partition.

```bash
touch ssh
```

### Configure Pi

1. Search Pi on network

    ```bash
    nmap -sn <base-ip-address>/24
    ## OR
    ssh pi@raspberrypi.local
    ## OR
    ssh pi@navio.local
    ```

2. Using *raspi-config* rename hostname and connect to wifi
    - Hostnames:
        1. leapfrog-root : master controller
        2. navio : pixhawk mimic controller
    - Wifi:
        - SSID: SERC Leapfrog
        - Pswd: *Refer the box* -> Hint: project hashname and timeline

3. Setup auto-login: On your local and Pi's

    ```bash
    ssh-keygen
    ssh-copy-id <username>@<hostip>
    ```

4. Install ROS on Raspberry Pi [link](https://wiki.ros.org/ROSberryPi/Installing%20ROS%20Melodic%20on%20the%20Raspberry%20Pi)

5. Install packages
```bash
sudo apt-get install make
```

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

## Connecting to Rasberry Pi

### Headless

1. PC to Pi connection
    1. Connect PI directly to the ethernet port.
    2. find ethernet ip, generally it is 10.0.42.1.
    3. Find PI on the local
    ```bash
    nmap -sn 10.0.42.1/24
    ```
    4. Connect to PI
    ```bash
    ssh pi@10.0.42.x
    ```

## Setup I2C communication
Refer [Electronics Wing|Raspi-I2C](https://www.electronicwings.com/raspberry-pi/raspberry-pi-i2c)
*Refer* [Docs](https://projects.drogon.net/raspberry-pi/wiringpi/i2c-library/)

```bash
sudo apt-get install libi2c-dev
sudo apt-get install python3-smbus
```

1. Enable raspi-config on Ubuntu
    ```bash
    wget https://archive.raspberrypi.org/debian/pool/main/r/raspi-config/raspi-config_20160527_all.deb -P /tmp
    sudo apt-get install libnewt0.52 whiptail parted triggerhappy lua5.1 alsa-utils -y
    sudo apt-get install -fy
    sudo dpkg -i /tmp/raspi-config_20160527_all.deb
    ```

## Setup UART
1. Goto ```/boot/firmware/```
2. Open file ```sudo nano config.txt```
3. Update the following, at the end.
```bash
enable_uart=1
dtoverlay=uart1
dtoverlay=uart2
dtoverlay=uart3
dtoverlay=uart4
```

## Setup Boost

1. Download Boost Libraries
```bash
wget https://dl.bintray.com/boostorg/release/1.75.0/source/boost_1_75_0.tar.bz2
tar --bzip2 -xf boost_1_75_0.tar.bz2
```
2. Install Boost
```bash
sudo ./bootstrap.sh
./b2 install
```

## SSH without password
1. On the host machine
```bash
# Select No if key already exist.
ssh-keygen -t rsa
ssh pi@x.x.x.x mkdir -p .ssh
cat .ssh/id_rsa.pub | ssh pi@x.x.x.x 'cat >> .ssh/authorized_keys'
```
1. Login to PI
```bash
ssh pi@x.x.x.x
```