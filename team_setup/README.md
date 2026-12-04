# WIT-LeRobot

A shared LeRobot development environment for the WIT robotics team, including automated installation, shared SO-101 calibration files, and teleoperation scripts.

## Table of Contents

- [Prerequisites](#1-prerequisites)
- [First-Time Installation](#2-first-time-installation)
- [Daily Usage](#3-daily-usage)
- [Teleoperation](#4-teleoperation)
- [Calibration](#5-calibration)
- [Further Development](#6-further-development)
- [Troubleshooting](#7-troubleshooting)

---

## 1. Prerequisites

### Software

- [Git](https://git-scm.com/downloads)
- [Miniforge (Conda)](https://github.com/conda-forge/miniforge)
- [VS Code](https://code.visualstudio.com/) (recommended)

Mac users should select the appropriate Miniforge installer for their processor (Apple Silicon or Intel).

### Hardware

- SO-101 leader arm
- SO-101 follower arm
- Two USB data connections
- Appropriate external power supplies

A USB hub or USB-A to USB-C data cable can be used if your computer does not have enough USB-C ports.

## 2. First-Time Installation

These steps only need to be completed once.

### Clone the repository

Open a terminal and run:

```bash
git clone -b wit-development https://github.com/AlejandroV404/WIT-lerobot.git
cd WIT-lerobot
```

### Install dependencies

**Windows (PowerShell)**

```powershell
.\team_setup\setup.ps1
```

**macOS (Terminal)**

```bash
bash team_setup/setup.sh
```

The installation script creates the Conda environment, installs the required dependencies, and installs LeRobot in editable mode.

Installation may take several minutes due to the machine learning dependencies.

### Activate the environment

```bash
conda activate lerobot
```

### Verify installation

```bash
python -m pip check
```

Expected output:

```text
No broken requirements found.
```

## 3. Daily Usage

**Always activate the LeRobot environment when opening a new terminal.**

```bash
conda activate lerobot
```

Make sure your terminal begins with `(lerobot)` before running any LeRobot commands.

This applies to all LeRobot functionality, including:

- Calibration
- Teleoperation
- Camera detection
- Data collection
- AI training and deployment

Run all project commands from the `WIT-lerobot` repository folder unless otherwise specified.

You do not need to run the installation script again each time you use LeRobot.

## 4. Teleoperation

### Connect the robot arms

1. Connect both arms to your computer via USB.
2. Connect their external power supplies.
3. Make sure the follower arm has enough clearance to move.

### Identify the ports

If you do not know which ports your arms are connected to, run:

```bash
lerobot-find-port
```

Follow the instructions to identify each arm individually.

Example port names:

| Windows | macOS |
|---|---|
| COM4 | /dev/tty.usbmodem1234 |
| COM6 | /dev/tty.usbmodem5678 |

Actual port names will vary between computers.

### Start teleoperation

**Windows**

```powershell
.\team_setup\teleoperate.ps1
```

**macOS**

```bash
bash team_setup/teleoperate.sh
```

Enter the corresponding follower and leader ports when prompted.

The follower arm should now mirror the movements of the leader arm.

### Stop teleoperation

Press `Ctrl+C` in the terminal.

Support the follower arm before stopping, as its motors may lose torque.

## 5. Calibration

Calibration files for the team's SO-101 arms are included in the repository:

```text
team_setup/
    calibration/
        follower/
        leader/
```

The teleoperation scripts automatically load these files.

Recalibration is not necessary when using the same physical robot arms unless their calibration has changed.

If you are using a different set of robot arms, you must calibrate them separately. Do not overwrite the team's shared calibration files with values from different hardware.

## 6. Further Development

LeRobot is installed in editable mode, allowing you to modify its source code without reinstalling it after every change.

Once installation is complete, continue following the official LeRobot documentation for additional functionality:

- Camera configuration
- Dataset recording
- Dataset playback
- Policy training
- Autonomous robot control
- AI model deployment

Official documentation: https://huggingface.co/docs/lerobot/

### GitHub Collaboration

Use the `wit-development` branch as the team's shared working version.

When developing new features, consider creating a separate branch to avoid breaking the team's working setup.

To download the latest changes to the development branch:

```bash
git pull origin wit-development
```

Run this while on `wit-development` with your local changes committed or safely stored.

## 7. Troubleshooting

### LeRobot commands are not recognized

Make sure the correct Conda environment is active:

```bash
conda activate lerobot
```

### PowerShell blocks script execution (Windows)

Run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
```

Then rerun the intended script.

### Missing compiler tools (Windows)

Some computers may require Visual Studio C++ Build Tools if a dependency needs to be compiled locally.

### Missing compiler tools (macOS)

Run:

```bash
xcode-select --install
```

### Robot connection errors

- Verify that both arms are powered.
- Check that the USB cables support data transfer.
- Verify the correct serial ports using `lerobot-find-port`.
- Make sure another program is not using the same ports.
- Check the motor communication cables.

### Dependency issues

Run:

```bash
python -m pip check
```

Report any missing or incompatible dependencies to the team.

---

**Note:** The Windows environment has been successfully tested on the SO-101 arms. macOS compatibility is currently experimental and requires installation and hardware testing.
