# Mininet Topologies and Packet Tracer Torus Lab

A hands-on **software-defined networking** lab that uses **Mininet** in a **VirtualBox VM** to create and inspect the standard emulated topologies (**minimal, single, tree, reversed, remote controller, OpenFlow 1.3, torus**) with **Open vSwitch**, and then rebuilds the **3 x 3 torus** in **Cisco Packet Tracer** with the same switch names and host addresses.

![Emulator](https://img.shields.io/badge/Emulator-Mininet-2E7D32)
![Switch](https://img.shields.io/badge/Switch-Open%20vSwitch-1565C0)
![Tool](https://img.shields.io/badge/Tool-Packet%20Tracer-00A5CF)

**Last updated:** December 11, 2026

---

## 📚 Project Objectives

- Import the **Mininet VM** (Ubuntu 20.04.1) into VirtualBox and read its network configuration
- Create seven topologies with `sudo mn` and inspect each one with `nodes`, `net`, `links` and `dump`
- Record each node's interfaces, IP address and role (controller, host, OVS switch)
- Explain how the **single, tree, reversed and torus** topologies differ and where a torus is used
- Recreate the 3 x 3 torus in **Packet Tracer** with matching names and addresses

---

## 🗺️ Network Topology

[![Torus topology](screenshots/01-network-diagram.png)](screenshots/01-network-diagram.png)

The diagram shows `sudo mn --topo torus,3,3`. All seven topologies are in [docs/topologies.md](docs/topologies.md).

---

## 📂 Repository Layout

```
Mininet-Topologies-and-Packet-Tracer-Torus-Lab/
├── README.md
├── .gitignore
├── docs/
│   ├── topology.md           # lab environment and addressing
│   ├── setup.md              # step-by-step (Parts A and B)
│   ├── topologies.md         # the seven topologies, nodes and links
│   ├── concepts.md           # Mininet, OVS, topology types, torus use cases
│   ├── verification.md       # checks and expected results
│   └── troubleshooting.md
├── scripts/
│   ├── run-topologies.sh     # dumps nodes, links and dump for every topology
│   └── verify-mininet.sh     # pingall test on each topology
└── screenshots/              # 3 numbered screenshots (personal details redacted)
```

---

## 🧰 Requirements

- **Oracle VirtualBox** and the **Mininet VM** image (Ubuntu 20.04.1) from the Mininet releases page on GitHub
- Login `mininet` / `mininet` (the default of the public image; change it if the VM is reachable from a network)
- **Cisco Packet Tracer 8.x** for the torus rebuild

---

## ⚙️ Setup

The full walkthrough is in [docs/setup.md](docs/setup.md). In short:

1. Download and extract the Mininet VM, then **File → Import Appliance** in VirtualBox and start it.
2. Log in and run `ifconfig` to read the VM's address ([screenshot 2](screenshots/02-mininet-vm-ifconfig.png)).
3. Run each of the seven `sudo mn` commands, use `nodes`, `net`, `links` and `dump`, then `exit` before the next one. `scripts/run-topologies.sh` does this in one go.
4. Rebuild the torus in Packet Tracer: nine switches `s1x1` to `s3x3`, nine PCs `h1x1` to `h3x3` with `10.0.0.1` to `10.0.0.9`.

```bash
./scripts/run-topologies.sh     # inside the Mininet VM
```

---

## 🖥️ Configuration

### The seven topologies

| # | Command | Hosts | Switches | Controller |
|---|---------|-------|----------|------------|
| i | `sudo mn` | 2 | 1 | built-in `127.0.0.1:6653` |
| ii | `sudo mn --topo single,2` | 2 | 1 | built-in |
| iii | `sudo mn --topo tree,depth=3,fanout=2` | 8 | 7 | built-in |
| iv | `sudo mn --topo reversed,2` | 2 | 1 | built-in |
| v | `sudo mn --controller=remote,ip=127.0.0.1,port=6633` | 2 | 1 | remote `127.0.0.1:6633` |
| vi | `sudo mn --controller=remote,ip=127.0.0.1 --switch=ovsk,protocols=OpenFlow13 --topo=single,3` | 3 | 1 | remote `127.0.0.1:6653`, OpenFlow 1.3 |
| vii | `sudo mn --topo torus,3,3` | 9 | 9 | built-in |

### Environment

| Item | Value |
|------|-------|
| VM | Mininet VM, Ubuntu 20.04.1 LTS (kernel 5.4) |
| VM address | `10.0.2.15/24` (VirtualBox NAT default) |
| Mininet host addresses | `10.0.0.0/8`, assigned in order from `10.0.0.1` |

---

## ✅ Usage & Verification

Details are in [docs/verification.md](docs/verification.md).

```text
$ ./scripts/verify-mininet.sh
==================================================
 Mininet verification
==================================================
[ OK ]  Open vSwitch is running
[ OK ]  i   default (minimal)  pingall
[ OK ]  ii  single,2           pingall
[ OK ]  iii tree,3,2           pingall
[ OK ]  iv  reversed,2         pingall
[ OK ]  vii torus,3,3          pingall
--------------------------------------------------
Result: 6 passed, 0 failed
```

Inside a Mininet session:

```text
mininet> nodes        # c0 h1 h2 s1
mininet> links        # h1-eth0<->s1-eth1 (OK OK)  h2-eth0<->s1-eth2 (OK OK)
mininet> pingall      # Results: 0% dropped (2/2 received)
```

---

## 🔍 How It Works

1. Mininet creates **network namespaces** for hosts and **Open vSwitch** instances for switches, joined by virtual Ethernet pairs, so a whole network runs inside one VM.
2. Each host gets an address from `10.0.0.0/8` in order. Switches show only their loopback `127.0.0.1` because they forward at layer 2.
3. A **controller** (`c0`) programs the switches over OpenFlow. The built-in one listens on `127.0.0.1:6653`; with `--controller=remote` Mininet connects to an external controller instead and, if none is running, hosts cannot reach each other.
4. The **torus** topology joins switches in a grid and connects the edges back to the opposite side, so every switch has four neighbours.

More background is in [docs/concepts.md](docs/concepts.md).

---

## 🖼️ Screenshots

| # | Screenshot | File |
|---|------------|------|
| 1 | Torus topology diagram | [01-network-diagram.png](screenshots/01-network-diagram.png) |
| 2 | Mininet VM `ifconfig` | [02-mininet-vm-ifconfig.png](screenshots/02-mininet-vm-ifconfig.png) |
| 3 | The torus rebuilt in Packet Tracer | [03-packet-tracer-torus.png](screenshots/03-packet-tracer-torus.png) |

Sensitive fields (names, IDs, MAC address and the Packet Tracer window title) are blacked out.

---

## 🔐 Security Notes

- The Mininet VM ships with the well-known login `mininet` / `mininet`. Keep it on a NAT network and change the password if the VM can be reached from outside.
- `sudo mn` changes the VM's networking (namespaces, OVS bridges). Run `sudo mn -c` to clean up after a crash.
- A remote controller on `127.0.0.1` is reachable only from the VM itself. Do not expose an OpenFlow controller port (`6633` or `6653`) to a network you do not control.

---

## 📖 References

- Mininet: https://mininet.org and the releases page on GitHub (VM images)
- Mininet walkthrough and `mn` command reference
- Open vSwitch documentation
- OpenFlow specification (1.0 and 1.3)
