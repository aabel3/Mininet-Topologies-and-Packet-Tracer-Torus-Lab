#!/bin/bash
##################################################
#  Mininet Topologies and Packet Tracer Torus Lab
#  verify-mininet.sh - ping test on each topology
#  Written by: Avraham Abel
##################################################
# Run inside the Mininet VM. Uses Mininet's built-in controller, so the
# remote-controller topologies (v and vi) are not included: with no
# controller listening on 6633 or 6653, their hosts cannot reach each other.

PASS=0; FAIL=0
check() {
  local name="$1"; shift
  if "$@" >/dev/null 2>&1; then echo "[ OK ]  $name"; PASS=$((PASS+1))
  else echo "[FAIL]  $name"; FAIL=$((FAIL+1)); fi
}

pingall_ok() {   # $@ = mn arguments; passes when 0% of packets are dropped
  sudo mn "$@" --test pingall 2>&1 | grep -q "0% dropped"
  local rc=$?
  sudo mn -c >/dev/null 2>&1
  return $rc
}

echo "=================================================="
echo " Mininet verification"
echo "=================================================="

check "Open vSwitch is running"            bash -c "sudo ovs-vsctl show"
check "i   default (minimal)  pingall"     pingall_ok
check "ii  single,2           pingall"     pingall_ok --topo single,2
check "iii tree,3,2           pingall"     pingall_ok --topo tree,depth=3,fanout=2
check "iv  reversed,2         pingall"     pingall_ok --topo reversed,2
check "vii torus,3,3          pingall"     pingall_ok --topo torus,3,3

echo "--------------------------------------------------"
echo "Result: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ]
