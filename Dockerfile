FROM docker.io/ros:noetic-ros-base-focal
ENV DEBIAN_FRONTEND=noninteractive

RUN apt update -y && apt install -y \
    git nano ros-$ROS_DISTRO-pcl-ros ros-$ROS_DISTRO-pcl-conversions \ 
    ros-$ROS_DISTRO-diagnostic-updater ros-$ROS_DISTRO-message-generation \
    libpcap-dev libyaml-cpp-dev libboost${BOOST_VERSION}-dev \
    ros-noetic-rosbridge-server

RUN mkdir -p /catkin_ws/src
WORKDIR /catkin_ws

RUN git clone https://github.com/Lslidar/Lslidar_ROS1_driver.git -b LS-S1_V1.0 src/Lslidar_ROS1_driver
RUN bash -c 'source /opt/ros/noetic/setup.bash && cd /catkin_ws && catkin_make'

COPY --chmod=+x entrypoint.sh start.sh /scripts/
COPY lslidar_n10p.launch lslidar_n10p_bridge.launch /launch/

ENTRYPOINT [ "/scripts/entrypoint.sh" ]
CMD [ "/scripts/start.sh" ]