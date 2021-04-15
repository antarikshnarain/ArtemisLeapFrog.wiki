*This page will include information to setup your system*

## ROS2 and Gazebo
### Versions
1. Gazebo - 11.x
2. [ROS-Noetic](https://wiki.ros.org/noetic/Installation/Ubuntu)
3. [ROS2-Foxy](https://index.ros.org/doc/ros2/Installation/Foxy/Linux-Install-Debians/)

- ROS2 was chosen because of the serverless architecture and clean code base. There is limited documentation available for ROS2 at the time of writing.
- The below instructions are for Linux distributions (Ubuntu based), for other operating systems, please refer the official documentation.
- The desktop/desktop-full version installs Gazebo by default.

**Setup Locale**
```bash
# Setup Locale
sudo locale-gen en_US en_US.UTF-8
sudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
export LANG=en_US.UTF-8
# Install required packages
sudo apt update && sudo apt install curl gnupg2 lsb-release
sudo apt-get install synaptic python3-lark
```

### Installation - Gazebo
```bash
# Setup APT
sudo sh -c 'echo "deb http://packages.osrfoundation.org/gazebo/ubuntu-stable focal main" > /etc/apt/sources.list.d/gazebo-stable.list'
wget https://packages.osrfoundation.org/gazebo.key -O - | sudo apt-key add -
# Install Gazebo
sudo apt-get update
sudo apt-get install gazebo11
# For developers that work on top of Gazebo, one extra package
sudo apt-get install libgazebo11-dev
```

### Installation ROS-Noetic
```bash
# Setup APT
sudo sh -c 'echo "deb http://packages.ros.org/ros/ubuntu focal main" > /etc/apt/sources.list.d/ros-latest.list'
sudo apt-key adv --keyserver 'hkp://keyserver.ubuntu.com:80' --recv-key C1CF6E31E6BADE8868B172B4F42ED6FBAB17C654
# Install ROS Noetic
sudo apt update
sudo apt install ros-noetic-desktop

sudo apt install ros-noetic-gazebo-ros-pkgs
# Catkin build tools
sudo apt-get install python-catkin-pkg python-catkin-tools

# Mavros package to communicate with 
sudo apt install ros-noetic-mavros ros-noetic-mavros-extras

```

### Installation ROS2-Foxy
```bash
# Setup APT
sudo apt update && sudo apt install curl gnupg2 lsb-release
curl -s https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc | sudo apt-key add -
sudo sh -c 'echo "deb [arch=$(dpkg --print-architecture)] http://packages.ros.org/ros2/ubuntu focal main" > /etc/apt/sources.list.d/ros2-latest.list'
# Install ROS2 Foxy
sudo apt-get update
sudo apt install ros-foxy-ros-base
## Desktop version
# sudo apt install ros-foxy-desktop

sudo apt install python3-argcomplete
sudo apt install ros-foxy-gazebo-ros-pkgs
sudo apt install python3-colcon-common-extensions
```

### Sourcing Packages

1. Gazebo
2. ROS-Noetic
    ```bash
    source /opt/ros/noetic/setup.bash
    ```
3. ROS-Foxy
    ```bash
    source /opt/ros/foxy/setup.bash
    ```
4. Uninstall ROS
    ```bash
    sudo apt remove ros-<ros_distro_name>-* && sudo apt autoremove
    ```

### Troubleshooting
1. **E: Unmet dependencies. Try 'apt --fix-broken install' with no packages (or specify a solution).** \
Using software 'Synaptic':
- Open Synaptic
- Navigate to Status->Broken
- Select all broken packages
- Apply the changes.

2. **the following packages have unmet dependencies:ros-foxy-desktop** \
The possible reason for this error is a lower version of ROS2 is restricting the installation. This error occurred when we tried to move from ROS2-Eloquent(Ubuntu 18.04) to ROS2-Foxy(Ubuntu 20.04).
*The below will clean all installation and versions of ROS.*
```bash
sudo apt clean
sudo apt-get remove ros-*
sudo apt-get purge ros-*
sudo apt autoremove
```

## LaTex with VSCode
### Setup
```bash
sudo apt-get install texlive texlive-base texlive-binaries texlive-fonts-recommended texlive-lang-english
sudo apt-get install latexmk
```
### Extension
1. Goto Extension manager, search for LaTex workshop and install the same.