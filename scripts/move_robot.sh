#!/usr/bin/env bash

set -e

# Source ROS 2
source /opt/ros/jazzy/setup.bash

echo "Searching for cmd_vel topic..."

CMD_VEL_TOPIC=$(ros2 topic list | grep '/cmd_vel$' | head -n 1)

if [ -z "$CMD_VEL_TOPIC" ]; then
    echo ""
    echo "ERROR:"
    echo "No cmd_vel topic found."
    echo "Start the simulation first."
    exit 1
fi

echo ""
echo "Using topic:"
echo "$CMD_VEL_TOPIC"
echo ""

echo "Keyboard Controls"
echo "-------------------------"
echo "i : Forward"
echo ", : Backward"
echo "j : Turn Left"
echo "l : Turn Right"
echo "k : Stop"
echo ""

ros2 run teleop_twist_keyboard teleop_twist_keyboard \
    --ros-args \
    -r cmd_vel:=$CMD_VEL_TOPIC
