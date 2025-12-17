FROM ros:foxy-ros-base

ENV DEBIAN_FRONTEND=noninteractive

# ------------------------------------------------------------
# ROS1 Noetic Repository
# ------------------------------------------------------------
RUN apt update && apt install -y \
    curl gnupg lsb-release && \
    curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key \
      | apt-key add - && \
    echo "deb http://packages.ros.org/ros/ubuntu focal main" \
      > /etc/apt/sources.list.d/ros1.list

# ------------------------------------------------------------
# ROS1 + ros1_bridge + rosbag2 + ROS1 message packages
# ------------------------------------------------------------
RUN apt update && apt install -y \
    ros-noetic-ros-base \
    ros-noetic-sensor-msgs \
    ros-noetic-geometry-msgs \
    ros-noetic-diagnostic-msgs \
    ros-noetic-bond \
    ros-noetic-velodyne-msgs \
    ros-noetic-nav-msgs \
    ros-noetic-tf \
    ros-noetic-tf2-msgs \
    ros-foxy-ros1-bridge \
    ros-foxy-ros2bag \
    && rm -rf /var/lib/apt/lists/*


CMD ["bash"]
