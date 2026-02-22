# Linux Process & Memory Monitor

## Overview
CLI tool for monitoring Linux system load, CPU usage and memory consumption.

## Features
- Load Average monitoring
- Top CPU processes
- Top Memory processes
- Background execution
- PID file management
- Start / Stop / Status control
- Logging system

## Architecture
Linux Kernel → Scheduler → Processes → Bash Monitor → Log File

## Usage

Start monitor:
./src/monitor.sh start

Check status:
./src/monitor.sh status

Stop monitor:
./src/monitor.sh stop

Logs:
logs/monitor.log

## Technologies
- Bash
- Linux /proc
- ps
- uptime
- background processes
- signals
