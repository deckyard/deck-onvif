# Discovery

```jennifer
for (def d in onvif.discover(3000)) {
    io.printf("%s %s (%s)\n", $d.address, $d.name, $d.hardware);
}
```

`onvif.discover` sends WS-Discovery (2005/04) `Probe` messages to the
multicast group `239.255.255.250:3702` and collects the `ProbeMatches` for
the given milliseconds (100 to 30000). Devices answer by unicast to the
sending socket, so no multicast group is joined and no privilege is needed.
UDP may drop a datagram: a device missing from one run may answer the next.

Two Probes go out, one per type: `dn:NetworkVideoTransmitter` (cameras) and
`tds:Device` (any ONVIF™ device, NVRs included). A device that matches both
is listed once, by its endpoint reference.

Each `Discovered` has the device's `endpoint` (a stable `urn:uuid:`), its
`address`, its `types` and `scopes`, and the `name` and `hardware` scopes
decoded. `from` is where the answer came from.

`address`, the URL for `onvif.device`, is the first `http(s)` one among the
`xaddrs` whose host is the IP address the answer came from. It is `""` when
there is none: a camera behind NAT names its inner address, some name a host.
`xaddrs` holds everything the device claims. Any host on the network can
answer a Probe and name any address there, and `onvif.device` sends your
credentials to the one you pick, so take one from `xaddrs` only when you know
the host.

## Options

```jennifer
def o as onvif.DiscoveryOptions init onvif.discoveryOptions();
$o.iface = "eth1";               # send on this interface (Linux)
$o.types = ["NetworkVideoTransmitter"];
$o.timeoutMs = 5000;
def found as list of onvif.Discovered init onvif.discoverWith($o);
```

- `iface` binds the socket to one interface (`SO_BINDTODEVICE`), for a host
  with several networks; the routing table picks one otherwise.
- `target` is where the Probes go: the multicast group by default, or one
  device's `host:3702` to probe it by unicast (useful across a router that
  does not forward multicast).

## What is skipped

An answer that is no ProbeMatches for these Probes (another message, a reply
to someone else's Probe, malformed XML, a datagram cut at 64 KiB) is
skipped, not an error: any device on the LAN can send to the socket. At most
`MAX_DEVICES` (256) devices are returned.
