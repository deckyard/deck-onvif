<!-- SPDX-License-Identifier: LGPL-3.0-only -->
<!-- SPDX-FileCopyrightText: Copyright (C) 2026 mplx <mplx@jennifer-lang.dev> -->

# @deckyard/onvif

IP cameras and NVRs over ONVIF™, the SOAP web services every vendor that
implements the ONVIF profiles (S streaming, T advanced streaming, G
recording) speaks. One client for all of them: find devices on the LAN, read
their identity and clock, list the media profiles with their RTSP and
snapshot addresses, fetch a snapshot, move a PTZ head and recall presets,
set brightness and focus, and pull events. `onvif.call` reaches every other
operation.

```jennifer
import "@deckyard/onvif/" as onvif;

def cam as onvif.Device init onvif.connect(
    onvif.device("http://192.168.1.64/onvif/device_service", "admin", $password));
for (def p in onvif.profiles($cam)) {
    io.printf("%s %dx%d %s\n", $p.name, $p.width, $p.height, onvif.streamUri($cam, $p.token).address);
}
```

Snippets assume that import. The trailing slash resolves to the entry module.

## Errors

A request the camera refused, or that failed, throws `onvif.OnvifError`,
kind `"onvif"`, with the HTTP `status`, the SOAP fault `code` (`Sender`,
`Receiver`), its first `subcode` and every level in `subcodes`
(`["ter:InvalidArgVal", "ter:NoProfile"]`), and the camera's `reason`. A
reply over the size cap is kind `"limit"`, a camera that does not answer in
time `"timeout"`, one that closes the connection mid-answer `"closed"`; a
camera that cannot be reached is the transport's `net.NetError` (kind
`"net"`, with `reason`, `sent` and `replied`), and a cancelled task stays
`"cancelled"`. Local checks (a bad URL, a token over
64 characters, a PTZ speed outside -1 to 1) are `OnvifError` with status 0,
thrown before anything is sent. No message carries a password or the query
of a URL. See [Other operations and errors](errors.md).

```jennifer
try {
    onvif.gotoPreset($cam, $profile, "7");
} catch (e) {
    if ($e.kind == "onvif" and $e.subcode == "ter:NotAuthorized") {
        io.printf("wrong user or password, or the clocks differ\n");
    } else {
        throw $e;
    }
}
```

## Guides

| Page | What it covers |
|---|---|
| [Connecting: auth, the clock, plain http](connecting.md) | WS-Security and HTTP Digest, the camera's clock, plain http, service addresses |
| [What happens on the wire](wire.md) | the SOAP requests a call sends |
| [Discovery](discovery.md) | finding cameras on the network |
| [Media: profiles, streams, snapshots](media.md) | profiles, stream and snapshot addresses, snapshots |
| [PTZ](ptz.md) | pan, tilt, zoom and presets |
| [Imaging](imaging.md) | brightness and focus |
| [Events](events.md) | subscribing to camera events |
| [Other operations and errors](errors.md) | `call`, `OnvifError` and the generic kinds |
| [Out of scope](scope.md) | what the deck leaves out |
| [How the deck is tested](testing.md) | the test setup |

## Trademarks

ONVIF™ is a trademark of ONVIF, Inc. Hikvision™ is a trademark of Hangzhou
Hikvision Digital Technology Co., Ltd. EZVIZ™ is a trademark of Hangzhou
EZVIZ Network Co., Ltd. Dahua™ is a trademark of Zhejiang Dahua Technology
Co., Ltd. Axis™ is a trademark of Axis AB. Other product and company names
may be trademarks of their respective owners. They are used only to identify
the products this deck works with. This deck is an independent project, not
affiliated with, sponsored or endorsed by ONVIF, Inc. or any camera vendor.
