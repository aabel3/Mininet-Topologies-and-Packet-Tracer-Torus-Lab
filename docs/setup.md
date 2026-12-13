# Setup

| Part | Task |
|------|------|
| 1 | Import and start the Mininet VM |
| 2 | Read the VM's IP configuration |
| 3 | Create the seven topologies |
| 4 | Record the topology information |
| 5 | Rebuild the torus in Packet Tracer |
| 6 | Testing |

---

## Part 1 - Import and start the Mininet VM

1. Download the **Ubuntu 20.04.1** Mininet VM image from the Mininet releases page on GitHub and extract it.
2. In VirtualBox choose **File → Import Appliance**, select the `.ovf` file and import.
3. Start the VM and log in with `mininet` / `mininet`.

## Part 2 - VM IP configuration

```bash
ifconfig
```

The VM has `eth0` `10.0.2.15` (NAT) and the loopback `127.0.0.1` ([screenshot 2](../screenshots/02-mininet-vm-ifconfig.png)).

## Part 3 - Create the topologies

Run each command, inspect the network, then `exit` before the next one:

```bash
sudo mn                                                        # i
sudo mn --topo single,2                                        # ii
sudo mn --topo tree,depth=3,fanout=2                           # iii
sudo mn --topo reversed,2                                      # iv
sudo mn --controller=remote,ip=127.0.0.1,port=6633             # v
sudo mn --controller=remote,ip=127.0.0.1 --switch=ovsk,protocols=OpenFlow13 --topo=single,3   # vi
sudo mn --topo torus,3,3                                       # vii
```

Mininet commands used at the `mininet>` prompt:

| Command | Shows |
|---------|-------|
| `nodes` | all nodes |
| `net` | each node's links and interfaces |
| `links` | every link and its status |
| `dump` | each host, switch and controller with interfaces, IP address and PID |
| `intfs`, `ports` | interfaces and switch ports |
| `pingall`, `pingpair` | reachability tests |

If a session ends badly, clean up with `sudo mn -c`.

## Part 4 - Record the topology information

Fill the tables in [topologies.md](topologies.md) from `dump` and `links`. PIDs change on every run, so they are not listed. `scripts/run-topologies.sh` saves the output of every topology to `output/`.

## Part 5 - Rebuild the torus in Packet Tracer

1. Add nine **3560-24PS** switches and name them `s1x1` to `s3x3`.
2. Add nine PCs `h1x1` to `h3x3`. Set their addresses to `10.0.0.1/24` to `10.0.0.9/24` in the order of the table in [topology.md](topology.md). Connect each PC to its own switch.
3. Connect each switch to its right and lower neighbours and join the last column to the first and the last row to the first, so every switch has four switch neighbours.
4. Send test pings between hosts ([screenshot 3](../screenshots/03-packet-tracer-torus.png)).

## Part 6 - Testing

Run [verification.md](verification.md).
