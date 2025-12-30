#!/bin/bash

#System Health Monitaring Script
#Author:Luna
#Date:30-12-25 (Tuesday)

v1_dir="$HOME/system-monitar-logs2"
v2_file="$v1_dir/system-$(date +%F-%H-%M-%S)"

mkdir -p "$v1_dir"
{

echo "Date & Time:"
echo $(date)
echo

echo "Uptime:"
echo $(uptime)
echo

echo "CPU Usage:"
top -bn1 | head -n 5
echo

echo "Memory Usage:"
free -h
echo

echo "Disk Usage:"
df -h
echo
echo "=====The-End====="
echo
} | tee "$v2_file"

