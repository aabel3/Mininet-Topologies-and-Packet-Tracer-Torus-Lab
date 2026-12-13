# Troubleshooting

| Part | Problem |
|------|---------|
| 1 | `sudo mn` fails: "Cannot find required executable" or "File exists" |
| 2 | Hosts cannot ping each other |
| 3 | "Unable to contact the remote controller" |
| 4 | The VM has no network |
| 5 | Torus in Packet Tracer: ping fails at first |

## Part 1 - `sudo mn` fails

A previous session left interfaces behind. Run `sudo mn -c`, then try again.

## Part 2 - Hosts cannot ping each other

With the built-in controller, `pingall` should show 0% dropped. If not, run `sudo mn -c` and recreate the network. With a remote controller, a controller must be listening on the given port.

## Part 3 - Unable to contact the remote controller

Expected for commands v and vi when nothing listens on `127.0.0.1:6633` (or `6653`). Start a controller (for example OpenDaylight) or use the default controller.

## Part 4 - The VM has no network

Check the VirtualBox adapter is set to NAT. `ifconfig` should show `eth0` with `10.0.2.15`.

## Part 5 - Torus in Packet Tracer: ping fails at first

The first ping can fail while switch ports come up and ARP resolves (the lab's first PDU showed *Failed* and the next ones *Successful*). Wait for the links to turn green, then ping again. A looped switch network also depends on spanning tree, so let it converge.
