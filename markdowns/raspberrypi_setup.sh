sudo locale-gen en_US en_US.UTF-8
sudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
export LANG=en_US.UTF-8
# Install required packages
sudo apt update && sudo apt install curl gnupg2 lsb-release
curl -s https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc | sudo apt-key add -
sudo sh -c 'echo "deb [arch=$(dpkg --print-architecture)] http://packages.ros.org/ros2/ubuntu focal main" > /etc/apt/sources.list.d/ros2-latest.list'
sudo apt-get update
sudo apt install ros-foxy-ros-base
sudo apt install python3-argcomplete
sudo apt install python3-colcon-common-extensions
sudo apt-get install python3-rosdep
sudo apt-get install wiringpi
sudo apt-get install libi2c-dev
sudo apt-get install python3-smbus
