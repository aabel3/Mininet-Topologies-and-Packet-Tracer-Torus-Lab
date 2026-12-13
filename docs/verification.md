# Verification

| Part | Check |
|------|-------|
| 1 | VM |
| 2 | Each topology |
| 3 | Torus in Packet Tracer |
| 4 | Final checklist |

## Part 1 - VM

`ifconfig` shows `eth0` `10.0.2.15` and `lo` `127.0.0.1` ([screenshot 2](../screenshots/02-mininet-vm-ifconfig.png)). `sudo ovs-vsctl show` works.

## Part 2 - Each topology

```bash
./scripts/verify-mininet.sh
```

| Topology | `nodes` | `pingall` |
|----------|---------|-----------|
| minimal, single,2, reversed,2 | c0 h1 h2 s1 | 0% dropped (2/2) |
| tree,3,2 | c0, h1 to h8, s1 to s7 | 0% dropped (56/56) |
| torus,3,3 | c0, 9 hosts, 9 switches | 0% dropped (72/72) |
| remote controller (v, vi) | as above | 100% dropped until a controller is running |

## Part 3 - Torus in Packet Tracer

| Check | Expected |
|-------|----------|
| Switch names | `s1x1` to `s3x3` |
| Host names and addresses | `h1x1` to `h3x3`, `10.0.0.1` to `10.0.0.9` |
| Links | each switch: one host and four neighbours |
| Ping `h1x1` to `h1x2` and `h1x3` | replies ([screenshot 3](../screenshots/03-packet-tracer-torus.png)) |

## Part 4 - Final checklist

- [ ] Mininet VM imported and started
- [ ] All seven topologies created and inspected
- [ ] Tables completed (nodes, interfaces, addresses)
- [ ] Differences between single, tree, reversed and torus explained
- [ ] Torus rebuilt in Packet Tracer with matching names and addresses
