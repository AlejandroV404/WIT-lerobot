#!/usr/bin/env bash
set -e

cd "$(dirname "$0")/.."

if [ "${CONDA_DEFAULT_ENV:-}" != "lerobot" ]; then
    echo "Activate LeRobot first:"
    echo "conda activate lerobot"
    exit 1
fi

echo "Available USB serial ports:"
ls /dev/cu.* /dev/tty.* 2>/dev/null || true

read -r -p "Enter follower port: " followerPort
read -r -p "Enter leader port: " leaderPort

lerobot-teleoperate \
    --robot.type=so101_follower \
    --robot.port="$followerPort" \
    --robot.id=my_awesome_follower_arm \
    --robot.calibration_dir=./team_setup/calibration/follower \
    --teleop.type=so101_leader \
    --teleop.port="$leaderPort" \
    --teleop.id=my_awesome_leader_arm \
    --teleop.calibration_dir=./team_setup/calibration/leader