<!-- SPDX-License-Identifier: LGPL-3.0-only -->
<!-- SPDX-FileCopyrightText: Copyright (C) 2026 mplx <mplx@jennifer-lang.dev> -->

# What happens on the wire

- **Discovery.** `onvif.discover(3000)` sends a WS-Discovery `Probe` to
  `239.255.255.250:3702` from a plain UDP socket and collects the
  `ProbeMatches` the devices send back by unicast. Each answer names the
  device service URL (`address`) to pass to `onvif.device`. See
  [Discovery](discovery.md).
- **Auth and the clock.** Every request is SOAP 1.2 over the bundled `soap`
  module and carries a WS-Security `UsernameToken` with a `PasswordDigest`:
  `base64(sha1(nonce + created + password))`, with a fresh 16-byte nonce
  and `Created` per request. The password itself is never sent. A camera
  refuses a `Created` far from its own clock, so `onvif.connect` first reads
  the camera's time (`GetSystemDateAndTime`, unsigned) and keeps the offset.
  A camera that also wants HTTP Digest answers `401` and gets it. See
  [Connecting](connecting.md).
- **Services.** `onvif.connect` asks the device service where the others
  are (`GetServices`, or `GetCapabilities` on old firmware): Media and
  Media2 for profiles and stream addresses, PTZ, Imaging, Events. An address
  on another host, or one that downgrades `https` to `http`, is moved onto
  the scheme, host and port you gave, since a camera behind NAT names its
  inner address ([Connecting](connecting.md)).
- **Plain http.** ONVIF cameras serve plain `http` on the LAN, so the deck
  allows it to private, link-local and loopback IP addresses; a host name or
  a public address needs `onvif.withPlainHttp`. HTTP Basic is never sent
  over plain `http`.
