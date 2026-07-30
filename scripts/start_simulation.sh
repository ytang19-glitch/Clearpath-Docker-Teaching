#!/usr/bin/env bash

set -e

# Source ROS 2
source /opt/ros/jazzy/setup.bash

echo "======================================="
echo " Starting Clearpath Gazebo Simulation"
echo "======================================="

# Check robot configuration
if [ ! -f /etc/clearpath/robot.yaml ]; then
    echo ""
    echo "ERROR:"
    echo "/etc/clearpath/robot.yaml was not found."
    exit 1
fi

echo ""
echo "Launching Gazebo..."

ros2 launch clearpath_gz simulation.launch.py \
    setup_path:=/etc/clearpath
