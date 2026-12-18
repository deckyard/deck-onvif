<!-- SPDX-License-Identifier: LGPL-3.0-only -->
<!-- SPDX-FileCopyrightText: Copyright (C) 2026 mplx <mplx@jennifer-lang.dev> -->

# Out of scope

- RTSP and video: the deck returns stream URLs; `ffmpeg`, a player, or
  Frigate™ (`@deckyard/frigate`) consume them.
- Push notifications (`Subscribe` with a consumer address): they need an
  HTTP endpoint the camera can reach. Pull-point subscriptions cover events.
- Profile M analytics, recording search and replay, device configuration
  (users, network, OSD): reachable through `onvif.call`, without helpers.
