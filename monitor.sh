#!/bin/sh

while inotifywait -q -e modify $1 ; do
    echo "$1 changed"
    # do whatever else you need to do
    echo "########## $1 changed ##########" >> monitor.log
    cat $1 >> monitor.log
done
