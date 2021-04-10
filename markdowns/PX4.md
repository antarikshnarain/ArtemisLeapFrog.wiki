# PixHawk Cube and PX4 Firmware

## PX4 Firmware

### Setup

1. Run the below command on the terminal.

  ```bash
  mkdir github
  git clone https://github.com/PX4/PX4-Autopilot.git --recursive
  ```

2. Replace the following: *Hardcoding it to 20.04 version*
  
  - "`lsb_release -rs`" : "20.04"
  - "`lsb_release -cs`" : "focal"

3. Run the following, after completion restart the system.

  ```bash
  ./Tools/setup/ubuntu.sh
  ```

4. Install QGroundControl Software

  ```bash
  sudo usermod -a -G dialout $USER
  sudo apt-get remove modemmanager -y
  sudo apt install gstreamer1.0-plugins-bad gstreamer1.0-libav gstreamer1.0-gl -y
  curl https://s3-us-west-2.amazonaws.com/qgroundcontrol/latest/QGroundControl.AppImage --output QGroundControl.AppImage
  chmod +x QGroundControl.AppImage
  ```

### Running the system

1. Demo Simulation Test
  - Open a new terminal **T1**
  ```bash
  cd PX4-Autopilot
  make px4_sitl jmavsim
  ```
  - Open another **T2**
  ```bash
  ./QGroundControl.AppImage
  ```
  - **T1**
  ```bash
  px4> commander takeoff
  px4> commander land
  ```

## Ground Station

1. Install QGroundControl Environment

    ```bash
    git clone https://github.com/mavlink/qgroundcontrol.git --recursive
    git submodule update
    ```

2. Install [Qt5](https://www.qt.io/download-open-source#section-2)

### References

1. [Docs-PX4-Dev_Setup](https://docs.px4.io/master/en/dev_setup/dev_env_linux_ubuntu.html)
2. [Docs-PX4-Building](https://docs.px4.io/master/en/dev_setup/building_px4.html)
3. [Docs-PX4-Mapping](https://docs.px4.io/master/en/flight_controller/pixhawk4.html)
4. [Docs-PX4-WithRaspberryPI](https://ardupilot.org/dev/docs/raspberry-pi-via-mavlink.html)
5. [Mavproxy-Communication](https://ardupilot.org/mavproxy/docs/getting_started/index.html)
