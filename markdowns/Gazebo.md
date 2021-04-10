# Gazebo ROS workspace

This workspace is designed to build solutions for Gazebo and ROS environment
combined using [colcon](https://colcon.readthedocs.io/en/released/)

## Install Gazebo 11
```bash
# Setup APT
sudo sh -c 'echo "deb http://packages.osrfoundation.org/gazebo/ubuntu-stable focal main" > /etc/apt/sources.list.d/gazebo-stable.list'
wget https://packages.osrfoundation.org/gazebo.key -O - | sudo apt-key add -
# Install Gazebo
sudo apt-get update
sudo apt-get install gazebo11
# For developers that work on top of Gazebo, one extra package
sudo apt-get install libgazebo11-dev

## Usage

Build and compile all packages with: 

```sh
colcon build --symlink-install
```

### Notes

- `src/models` contains custom models that need to be loaded into a world.
- In order to load models and plugins correctly `GAZEBO_PLUGIN_PATH` and
  `GAZEBO_MODEL_PATH` need to be set correctly.

Run the following script to set path vars to the defaults needed for this
directory structure.

```sh
source ./path_setup.sh
```

## Credits
The base source code has been cloned from 
- [Main Repository OSRF](https://github.com/ros-simulation/gazebo_ros_pkgs/tree/ros2)
- [Forked Repository](https://github.com/antarikshnarain/gazebo_ros_pkgs/tree/ros2)