# Topology

![Torus topology](../screenshots/01-network-diagram.png)

## Environment

| Item | Value |
|------|-------|
| Hypervisor | Oracle VirtualBox |
| Mininet VM | Ubuntu 20.04.1 LTS, kernel 5.4, hostname `mininet-vm` |
| VM interface | `eth0` `10.0.2.15/24` (VirtualBox NAT) and `lo` `127.0.0.1` ([screenshot 2](../screenshots/02-mininet-vm-ifconfig.png)) |
| Emulated network | `10.0.0.0/8`, hosts numbered from `10.0.0.1` |
| Controller | built-in `c0`, `127.0.0.1:6653` (or remote, see [topologies.md](topologies.md)) |

## The torus in the diagram

`sudo mn --topo torus,3,3` creates 9 switches `s1x1` to `s3x3` in a 3 x 3 grid and one host per switch, `h1x1` to `h3x3`.

| Host | Address | Host | Address | Host | Address |
|------|---------|------|---------|------|---------|
| h1x1 | `10.0.0.1` | h1x2 | `10.0.0.2` | h1x3 | `10.0.0.3` |
| h2x1 | `10.0.0.4` | h2x2 | `10.0.0.5` | h2x3 | `10.0.0.6` |
| h3x1 | `10.0.0.7` | h3x2 | `10.0.0.8` | h3x3 | `10.0.0.9` |

Each switch has five ports: one to its host and four to neighbouring switches (right, left, up, down, wrapping at the edges). That makes 18 switch-to-switch links plus 9 host links.
