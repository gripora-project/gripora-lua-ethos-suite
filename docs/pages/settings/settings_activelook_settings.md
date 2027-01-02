---
title: "Settings"
sidebar_label: "Settings"
sidebar_position: 10
documentation_status: draft
source: app/pages/settings_activelook_settings.lua
---

# Settings

> Draft scaffold. Extracted labels may be incomplete or out of order. Behaviour,
> displayed units, defaults and save effects require source review.

TODO: Explain what this page controls and when a pilot would use it.

## Where to find it

*System* → *Settings* → *ActiveLook* → *Settings*

Available without a flight controller connection; the background task must be running. Hidden below the *Intermediate* user level.

## Settings

| Setting | What it does |
| --- | --- |
| Gripora ActiveLook | Enables the Gripora glasses display. Off by default. The suite loads its glasses widget at startup only while this is on; switching it on shows a reminder to restart the transmitter. While it is not loaded, an empty placeholder is registered in its place, so a model that still has the widget on a glasses screen shows nothing there instead of a missing-widget warning. |
| Hide Display | TODO: explain behaviour, displayed units, range and conditions. |
| Offset X | TODO: explain behaviour, displayed units, range and conditions. |
| Offset Y | TODO: explain behaviour, displayed units, range and conditions. |

## Notes

TODO: Verify persistence, reboot behaviour, profile scope and any restrictions in
this page and its shared helpers. Codec defaults may be UI fallbacks rather than
firmware defaults; wire values may need scaling before display.

## Source

[Page implementation](../../../src/grsuite/app/pages/settings_activelook_settings.lua). Menu conditions come from `app/menu_data.lua`.

*Scaffolded against GRSuite Ethos 2.3.1; content awaiting review.*
