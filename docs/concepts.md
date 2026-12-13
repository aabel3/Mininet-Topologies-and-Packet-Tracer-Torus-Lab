# Concepts

| Part | Topic |
|------|-------|
| 1 | Mininet and Open vSwitch |
| 2 | The topologies compared |
| 3 | Where a torus is used |
| 4 | Controllers and OpenFlow |

## Part 1 - Mininet and Open vSwitch

**Mininet** emulates a whole network on one machine. Hosts are Linux network namespaces, links are virtual Ethernet pairs and switches are **Open vSwitch (OVS)** instances, a multilayer open-source virtual switch. Because the hosts run real Linux networking, real tools such as `ping` work.

## Part 2 - The topologies compared

| Topology | Structure | Characteristics |
|----------|-----------|-----------------|
| single | One switch with N hosts | Simplest. One switch is a single point of failure |
| minimal | single with 2 hosts | Mininet's default |
| tree | Switches in levels (`depth`) with `fanout` children each, hosts on the leaves | Hierarchical like an access/distribution/core network. The upper links can become bottlenecks |
| reversed | Like single, but hosts attach to the switch ports in reverse order (`h1` on the highest port) | Same connectivity as single. Useful to test that tools do not assume port numbers match host numbers |
| torus | A grid of switches with the edges wrapped around, one host per switch | Every switch has four neighbours, many alternate paths, more links and complexity |

`reversed` is a variation of **single**, not of tree.

## Part 3 - Where a torus is used

Torus networks are used in **high-performance computing**: supercomputer interconnects and large machine-learning clusters link their nodes in 2-D or 3-D tori. The wrap-around gives many equal-length paths, so traffic can be spread out (load balancing), the network tolerates link failures and the longest distance between two nodes is short (low latency). The price is a lot of links and more complex routing.

## Part 4 - Controllers and OpenFlow

An OpenFlow switch asks a **controller** how to forward packets it has no rule for. Mininet's built-in controller `c0` listens on `127.0.0.1:6653`. With `--controller=remote`, Mininet connects to an external controller (such as OpenDaylight) at the IP and port given; without one running, the switch has no rules and hosts cannot talk. `--switch=ovsk,protocols=OpenFlow13` makes OVS speak OpenFlow 1.3.
