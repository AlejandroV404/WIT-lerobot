# WIT-LeRobot Windows Setup (Scroll Down for Mac)

## Prerequisites

- Git
- Miniforge (Conda)
- VS Code (recommended)
- SO-101 leader and follower arms
- USB data cables and appropriate external power supplies

## First-time installation

Open PowerShell and run:

```powershell
git clone -b wit-development https://github.com/AlejandroV404/WIT-lerobot.git
cd WIT-lerobot
.\team_setup\setup.ps1
conda activate lerobot
```

Installation may take several minutes because of the machine learning dependencies.

## Daily Usage and Teleoperation

Every time you open a new terminal in VS code or powershell, activate the LeRobot Conda environment:

```powershell
conda activate lerobot
```

Make sure your terminal begins with `(lerobot)` before running any LeRobot commands.

You must activate the environment before using any LeRobot functionality, including calibration, teleoperation, camera detection, data collection, and training.

### Start teleoperation

1. Connect both robot arms via USB.
2. Connect their external power supplies.
3. Run:

```powershell
.\team_setup\teleoperate.ps1
```

4. Enter the corresponding COM ports when prompted.

If you do not know the COM ports, run:

```powershell
lerobot-find-port
```

Shared calibration files are automatically loaded by the teleoperation script.

Press `Ctrl+C` to stop teleoperation. 

### Important

- `setup.ps1` only needs to be run during first-time installation.
- `conda activate lerobot` must be run in every new terminal unless the environment is already active.
- `teleoperate.ps1` must be run whenever you want to start teleoperation.
- Recalibration is not necessary when using the same physical arms unless their calibration has changed.


## To Continue

LeRobot is installed in editable mode. You can modify its source code and continue following the official LeRobot documentation for camera setup, data collection, training, and deployment.

Documentation: https://huggingface.co/docs/lerobot/

## Troubleshooting

If PowerShell blocks script execution, run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
```


## macOS Installation (Hopefully Works)

### Prerequisites

- Git
- Miniforge (select the appropriate Apple Silicon or Intel installer)
- VS Code (recommended)

### First-time installation

```bash
git clone https://github.com/AlejandroV404/WIT-lerobot.git
cd WIT-lerobot
bash team_setup/setup.sh
conda activate lerobot
```

### Daily usage

Always activate the LeRobot environment when opening a new terminal:

```bash
conda activate lerobot
```

Make sure `(lerobot)` appears in your terminal before running LeRobot commands.

### Teleoperation

Connect and power both robot arms, then run:

```bash
bash team_setup/teleoperate.sh
```

Enter the serial ports corresponding to the follower and leader arms.

To identify the ports, run:

```bash
lerobot-find-port
```

The shared calibration files are automatically loaded by the teleoperation script when using the team's physical robot arms.

Press Ctrl+C to stop teleoperation. Support the follower arm before stopping.

### Troubleshooting

If compiler tools are required, run:

```bash
xcode-select --install
```

macOS compatibility is currently experimental and requires hardware testing.
