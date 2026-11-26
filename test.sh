TEST_NAME=gothi-ssh
need_pkg gothi-ssh
ok manifest test -f /opt/gothi/modules/ssh/module.json
contains module-found "SSH server (switch)" sh -c 'PYTHONPATH=/opt/gothi/lib python3 -W ignore -m gothi --modules'
contains no-failures "0 failed" sh -c 'PYTHONPATH=/opt/gothi/lib python3 -W ignore -m gothi --modules'
# the commands of the manifest, as the user (gothi runs as the user)
M() { PYTHONPATH=/opt/gothi/lib python3 -W ignore -c "import json, sys; print(json.load(open('/opt/gothi/modules/ssh/module.json'))[sys.argv[1]])" "$1"; }
U() { su user -c "$(M "$1")"; }
contains info-is-an-address "ssh user@" U info
# the real switch, only when the server runs now: stop, check, start, wait for the port, check. An open session (this one) is not cut by that,
# and the server is started again in every case.
cycle() {
    U status || { echo "not running: skipped"; return; }
    U stop; sleep 2
    if U status; then echo "still-up"; else echo "went-down"; fi
    U start
    n=0; until U ready; do n=$((n + 1)); [ $n -gt 20 ] && echo "no-answer" && return; sleep 1; done
    U status && echo "came-back"
}
contains switch-cycle "came-back" cycle
summary
