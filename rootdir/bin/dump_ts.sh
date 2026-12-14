#!/bin/sh

function start_dump_ts_950()
{
    local pid=$(getprop vendor.sys.dump_ts.pid 2>/dev/null)

    if [[ ! -z "$pid" ]]; then
        return
    fi

    rm -fr /data/vendor/ts_dump*.ts

    setprop vendor.sys.dump_ts.pid "$$"

    echo ts2 > /sys/class/stb/demux1_source
    echo ts > /sys/class/stb/dvr1_mode

    echo dmx1 > /sys/class/stb/asyncfifo1_source

    echo -n 'setsrc 1 1 2\nstart 1 /data/vendor/ts_dump.ts 1 0\n' | LD_LIBRARY_PATH=/vendor/lib/ /vendor/bin/am_dvr_test
}

function stop_dump_ts_950()
{
    local pid=$(getprop vendor.sys.dump_ts.pid 2>/dev/null)

    if [[ ! -z "$pid" ]]; then
        kill -9 $pid
    fi

    if [ -f /data/vendor/ts_dump.ts ]; then
        chmod 0775 /data/vendor/ts_dump.ts
    fi

    sync

    setprop vendor.sys.dump_ts.pid ""
}

function start_dump_ts_962()
{
    local sid=$(getprop vendor.sys.dump_ts.sid 2>/dev/null)

    if [[ ! -z "$sid" ]]; then
        return
    fi

    rm -fr /data/vendor/ts_dump*.ts

    local sid_text=$(sed -n /dmx0/p /sys/class/stb/dmx_setting | grep -Eo sid:.*)

    if [[ -z "$sid_text" ]]; then
        return
    fi

    echo ${sid_text/sid:/} > /sys/class/dmx/dump_ts

    setprop vendor.sys.dump_ts.sid "${sid_text/sid:/}"
}

function stop_dump_ts_962()
{
    sid=$(getprop vendor.sys.dump_ts.sid 2>/dev/null)

    if [[ -z "$sid" ]]; then
        return
    fi

    echo -1 > /sys/class/dmx/dump_ts

    mv /data/vendor/ts_dump_*.ts /data/vendor/ts_dump.ts

    if [ -f /data/vendor/ts_dump.ts ]; then
        chmod 0775 /data/vendor/ts_dump.ts
    fi

    sync

    setprop vendor.sys.dump_ts.sid ""
}

product=$(getprop ro.vendor.build.id)

if [ $# -eq 0 ]; then
    echo "dump_ts.sh --start"
    echo "dump_ts.sh --stop"
else
    if [[ "$1" == "--start" ]]; then
        echo "*** start"

        if [[ "$product" == "AML950T" ]]; then
            start_dump_ts_950
        elif [[ "$product" == "AML962T" ]]; then
            start_dump_ts_962
        else
            echo "invalid product."
        fi
    elif [[ "$1" == "--stop" ]]; then
        echo "*** stop"

        if [[ "$product" == "AML950T" ]]; then
            stop_dump_ts_950
        elif [[ "$product" == "AML962T" ]]; then
            stop_dump_ts_962
        else
            echo "invalid product."
        fi
    elif [[ "$1" == "--clean" ]]; then
        echo "*** clean"

        rm -fr /data/vendor/ts_dump*.ts
    else
        echo "invalid arguments: $*"
    fi
fi
