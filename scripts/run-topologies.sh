#!/bin/bash
##################################################
#  Mininet Topologies and Packet Tracer Torus Lab
#  run-topologies.sh - dump each topology to a file
#  Written by: Avraham Abel
##################################################
# Run inside the Mininet VM:  ./run-topologies.sh
# For each topology it runs the Mininet commands nodes, net, links, dump
# and saves the output in ./output/<name>.txt

mkdir -p output

# name | mn arguments
TOPOS=(
  "i-minimal|"
  "ii-single2|--topo single,2"
  "iii-tree-d3-f2|--topo tree,depth=3,fanout=2"
  "iv-reversed2|--topo reversed,2"
  "v-remote-6633|--controller=remote,ip=127.0.0.1,port=6633"
  "vi-single3-of13|--controller=remote,ip=127.0.0.1 --switch=ovsk,protocols=OpenFlow13 --topo=single,3"
  "vii-torus33|--topo torus,3,3"
)

for entry in "${TOPOS[@]}"; do
  name="${entry%%|*}"
  args="${entry#*|}"
  echo "[run] sudo mn $args"
  # shellcheck disable=SC2086
  printf 'nodes\nnet\nlinks\ndump\nexit\n' | sudo mn $args > "output/$name.txt" 2>&1
  sudo mn -c >/dev/null 2>&1       # clean up between runs
done

echo "Saved to ./output/"
