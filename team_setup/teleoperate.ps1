Set-Location "$PSScriptRoot\.."

Write-Host "Available COM ports:"
[System.IO.Ports.SerialPort]::GetPortNames()

$followerPort = Read-Host "Enter follower COM port"
$leaderPort = Read-Host "Enter leader COM port"

Write-Host "Press Ctrl + C to stop"

lerobot-teleoperate `
    --robot.type=so101_follower `
    --robot.port=$followerPort `
    --robot.id=my_awesome_follower_arm `
    --robot.calibration_dir=./team_setup/calibration/follower `
    --teleop.type=so101_leader `
    --teleop.port=$leaderPort `
    --teleop.id=my_awesome_leader_arm `
    --teleop.calibration_dir=./team_setup/calibration/leader