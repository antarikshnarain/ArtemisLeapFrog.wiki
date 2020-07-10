*This page will include information to setup your system*

## ROS2 and Gazebo
### Versions
1. Gazebo - 9.x
2. ROS2
   1. Ubuntu 18.04 - [ROS-Eloquent](https://index.ros.org/doc/ros2/Installation/Eloquent/Linux-Install-Debians/)
   2. Ubuntu 20.04 - [ROS-Foxy](https://index.ros.org/doc/ros2/Installation/Foxy/Linux-Install-Debians/)
*Note: ROS2 was chosen because of the serverless architecture and clean code base. There is limited documentation available for ROS2 at the time of writing.*

### Installation
*The below instructions are for Linux distributions (Ubuntu based), for other operating systems, please refer the official documentation*


### Troubleshooting
1. *E: Unmet dependencies. Try 'apt --fix-broken install' with no packages (or specify a solution).*
Using software 'Synaptic':
- Open Synaptic
- Navigate to Status->Broken
- Select all broken packages
- Apply the changes.

2. *the following packages have unmet dependencies:ros-foxy-desktop*
The possible reason for this error is a lower version of ROS2 is restricting the installation. This error occurred when we tried to move from ROS2-Eloquent(Ubuntu 18.04) to ROS2-Foxy(Ubuntu 20.04).
**The below will clean all installation and versions of ROS.**
```bash
sudo apt autoremove
sudo apt clean
sudo apt update
sudo apt-get remove ros-*
```

