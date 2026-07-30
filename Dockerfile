############################################################
# Base image
# ----------------------------------------------------------
# Ubuntu 24.04 + ROS 2 Jazzy Desktop Full
############################################################
FROM osrf/ros:jazzy-desktop-full


############################################################
# Prevent interactive apt questions
############################################################
ENV DEBIAN_FRONTEND=noninteractive


############################################################
# ROS distribution
############################################################
ENV ROS_DISTRO=jazzy


############################################################
# Install Linux tools and Clearpath Gazebo simulation
############################################################
RUN apt-get update && apt-get install -y \
    curl \
    git \
    nano \
    vim \
    bash-completion \
    python3-pip \
    python3-rosdep \
    python3-colcon-common-extensions \
    ros-jazzy-clearpath-gz \
    ros-jazzy-clearpath-description \
    && rm -rf /var/lib/apt/lists/*


############################################################
# Create Clearpath workspace and configuration directories
############################################################
RUN mkdir -p \
    /clearpath_ws/src \
    /clearpath_ws/config \
    /etc/clearpath


############################################################
# Copy the Clearpath robot configuration
#
# Host project structure:
#
# Clearpath-Docker-Teaching/
# ├── Dockerfile
# └── config/
#     └── robot.yaml
############################################################
COPY config/robot.yaml /clearpath_ws/config/robot.yaml


############################################################
# Copy robot.yaml to the standard Clearpath location
############################################################
RUN cp /clearpath_ws/config/robot.yaml \
       /etc/clearpath/robot.yaml


############################################################
# Set workspace as the default directory
############################################################
WORKDIR /clearpath_ws


############################################################
# Automatically source ROS 2
############################################################
RUN echo "source /opt/ros/jazzy/setup.bash" \
    >> /root/.bashrc


############################################################
# Source the workspace automatically if it has been built
############################################################
RUN echo 'if [ -f /clearpath_ws/install/setup.bash ]; then' \
    >> /root/.bashrc && \
    echo '    source /clearpath_ws/install/setup.bash' \
    >> /root/.bashrc && \
    echo 'fi' \
    >> /root/.bashrc


############################################################
# ROS Docker entrypoint
############################################################
ENTRYPOINT ["/ros_entrypoint.sh"]


############################################################
# Default command
############################################################
CMD ["bash"]