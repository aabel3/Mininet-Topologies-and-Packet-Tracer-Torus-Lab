# Topologies

Nodes, interfaces and addresses for the seven topologies. Addresses and port numbers follow Mininet's naming rules. Process IDs change on every run and are left out.

| Part | Topology |
|------|----------|
| i, ii | Minimal and single,2 |
| iii | Tree, depth 3, fanout 2 |
| iv | Reversed, 2 |
| v | Remote controller on port 6633 |
| vi | Single,3 with OpenFlow 1.3 |
| vii | Torus, 3 x 3 |

Every switch also has a loopback `lo` `127.0.0.1` (the "OVS switch local loopback") and every host is a separate network namespace with one interface `hN-eth0`.

## Parts i and ii - minimal and single,2 (identical networks)

| Node | Role | Interfaces | Address |
|------|------|------------|---------|
| c0 | Controller | | `127.0.0.1:6653` |
| h1 | Host | `h1-eth0` to `s1-eth1` | `10.0.0.1` |
| h2 | Host | `h2-eth0` to `s1-eth2` | `10.0.0.2` |
| s1 | OVS switch | `s1-eth1`, `s1-eth2`, `lo` | `127.0.0.1` |

`sudo mn` with no arguments builds the **minimal** topology, which is one switch and two hosts, the same as `single,2`.

## Part iii - tree, depth 3, fanout 2

8 hosts, 7 switches. `s1` is the root, `s2` and `s5` are its children, and `s3`, `s4`, `s6`, `s7` are the leaf switches.

| Node | Role | Connected to | Address |
|------|------|--------------|---------|
| c0 | Controller | | `127.0.0.1:6653` |
| h1, h2 | Hosts | `s3-eth1`, `s3-eth2` | `10.0.0.1`, `10.0.0.2` |
| h3, h4 | Hosts | `s4-eth1`, `s4-eth2` | `10.0.0.3`, `10.0.0.4` |
| h5, h6 | Hosts | `s6-eth1`, `s6-eth2` | `10.0.0.5`, `10.0.0.6` |
| h7, h8 | Hosts | `s7-eth1`, `s7-eth2` | `10.0.0.7`, `10.0.0.8` |
| s3, s4, s6, s7 | Leaf switches | two hosts and their parent | `127.0.0.1` |
| s2, s5 | Middle switches | two leaf switches and `s1` | `127.0.0.1` |
| s1 | Root switch | `s2`, `s5` | `127.0.0.1` |

Switch links: `s1-s2`, `s1-s5`, `s2-s3`, `s2-s4`, `s5-s6`, `s5-s7`.

## Part iv - reversed,2

| Node | Role | Interfaces | Address |
|------|------|------------|---------|
| c0 | Controller | | `127.0.0.1:6653` |
| h1 | Host | `h1-eth0` to `s1-eth2` | `10.0.0.1` |
| h2 | Host | `h2-eth0` to `s1-eth1` | `10.0.0.2` |
| s1 | OVS switch | `s1-eth1`, `s1-eth2` | `127.0.0.1` |

Same as `single,2`, but the hosts are plugged into the switch ports in **reverse order**: `h1` goes to the highest port.

## Part v - remote controller, port 6633

Minimal topology (`h1` to `s1-eth1`, `h2` to `s1-eth2`), but `c0` is a **remote** controller at `127.0.0.1:6633`. No controller listens there, so Mininet warns that it cannot connect and the hosts cannot ping each other until one is started.

## Part vi - single,3, OpenFlow 1.3, remote controller

| Node | Role | Interfaces | Address |
|------|------|------------|---------|
| c0 | Remote controller | | `127.0.0.1:6653` (default port) |
| h1, h2, h3 | Hosts | `s1-eth1`, `s1-eth2`, `s1-eth3` | `10.0.0.1`, `.2`, `.3` |
| s1 | OVS switch, OpenFlow 1.3 | `s1-eth1` to `s1-eth3` | `127.0.0.1` |

## Part vii - torus,3,3

9 hosts, 9 switches, `c0` `127.0.0.1:6653`. Host `hIxJ` connects to `hIxJ-eth0` ↔ `sIxJ-eth1`.

| Host | Address | Switch |
|------|---------|--------|
| h1x1, h1x2, h1x3 | `10.0.0.1`, `.2`, `.3` | s1x1, s1x2, s1x3 |
| h2x1, h2x2, h2x3 | `10.0.0.4`, `.5`, `.6` | s2x1, s2x2, s2x3 |
| h3x1, h3x2, h3x3 | `10.0.0.7`, `.8`, `.9` | s3x1, s3x2, s3x3 |

Each switch also links to its right and lower neighbour, wrapping at the edges (see [topology.md](topology.md)).
