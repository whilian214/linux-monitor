#!/bin/bash

LOG_DIR="logs"
LOG_FILE="$LOG_DIR/monitor.log"
PID_FILE="run/monitor.pid"

mkdir -p "$LOG_DIR" run

start() {
    if [ -f "$PID_FILE" ]; then
        echo "Monitor already running (PID $(cat $PID_FILE))"
        exit 1
    fi

    echo "Starting monitor..."

    (
        while true; do
            echo "============================"
            echo "Timestamp: $(date)"
            echo ""

            echo "Load Average:"
            uptime
            echo ""

            echo "Top 5 CPU processes:"
            ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
            echo ""

            echo "Top 5 Memory processes:"
            ps -eo pid,comm,%mem --sort=-%mem | head -n 6
            echo ""

            sleep 5
        done
    ) >> "$LOG_FILE" 2>&1 &

    echo $! > "$PID_FILE"
    echo "Monitor started with PID $(cat $PID_FILE)"
}

stop() {
    if [ ! -f "$PID_FILE" ]; then
        echo "Monitor is not running"
        exit 1
    fi

    PID=$(cat "$PID_FILE")
    kill "$PID"
    rm "$PID_FILE"
    echo "Monitor stopped"
}

status() {
    if [ -f "$PID_FILE" ]; then
        echo "Monitor running (PID $(cat $PID_FILE))"
    else
        echo "Monitor not running"
    fi
}

case "$1" in
    start) start ;;
    stop) stop ;;
    status) status ;;
    *)
        echo "Usage: $0 {start|stop|status}"
        exit 1
        ;;
esac
