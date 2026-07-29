FROM ros:jazzy

ENV DEBIAN_FRONTEND=noninteractive

# Install ROS 2, Clearpath, Gazebo, and OpenGL dependencies
RUN apt-get update && apt-get install -y \
    ros-jazzy-ros-gz \
    ros-jazzy-clearpath-simulator \
    ros-jazzy-clearpath-viz \
    ros-jazzy-teleop-twist-keyboard \
    ros-jazzy-robot-state-publisher \
    ros-jazzy-joint-state-publisher-gui \
    ros-jazzy-rviz2 \
    ros-jazzy-ros2-control \
    ros-jazzy-ros2-controllers \
    python3-colcon-common-extensions \
    mesa-utils \
    libgl1 \
    libgl1-mesa-dri \
    libglx-mesa0 \
    libegl-mesa0 \
    libx11-6 \
    libx11-xcb1 \
    libxcb-dri3-0 \
    git \
    nano \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /clearpath_ws

RUN echo "source /opt/ros/jazzy/setup.bash" >> /root/.bashrc

CMD ["bash"]

# The Dockerfile is the blueprint (recipe) for creating a Docker image.