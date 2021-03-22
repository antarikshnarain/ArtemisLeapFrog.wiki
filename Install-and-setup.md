*This page will include information to setup your system*

## ROS2 and Gazebo
### Versions
1. Gazebo - 9.x
2. ROS2
   1. Ubuntu 18.04 (Bionic) - [ROS-Eloquent](https://index.ros.org/doc/ros2/Installation/Eloquent/Linux-Install-Debians/)
   2. Ubuntu 20.04 (Focal) - [ROS-Foxy](https://index.ros.org/doc/ros2/Installation/Foxy/Linux-Install-Debians/) \
*Note: ROS2 was chosen because of the serverless architecture and clean code base. There is limited documentation available for ROS2 at the time of writing.*

### Installation
The below instructions are for Linux distributions (Ubuntu based), for other operating systems, please refer the official documentation
1. Setup Locale
    ```bash
    sudo locale-gen en_US en_US.UTF-8
    sudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
    export LANG=en_US.UTF-8
    ```
2. Add ROS sources
    The architecture is coded to amd64 and distro version 'focal'. Change the distro version to 'bionic' for Ubuntu (18.04)
    ```bash
    sudo apt update && sudo apt install curl gnupg2 lsb-release
    curl -s https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc | sudo apt-key add -
    sudo sh -c 'echo "deb [arch=amd64] http://packages.ros.org/ros2/ubuntu focal main" > /etc/apt/sources.list.d/ros2-latest.list'
    ```
    3. Install ROS Dependencies
    ```bash
    sudo apt-get install synaptics python3-lark
    ```
4. Install ROS packages
    *Note: The desktop/desktop-full version installs Gazebo by default.*
    ```bash
    sudo apt update
    sudo apt install ros-foxy-desktop
    sudo apt install python3-argcomplete
    sudo apt install ros-foxy-gazebo-ros-pkgs
    sudo apt install python3-colcon-common-extensions
    ```
5. Source ROS
    ```bash
    source /opt/ros/foxy/setup.bash
    ```
    *Note: the above command can be added to .bashrc file, that way ROS is loaded by default in terminal*
6. Uninstall ROS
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