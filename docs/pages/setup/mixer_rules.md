---
title: "Mixer Rules"
sidebar_label: "Mixer Rules"
sidebar_position: 90
documentation_status: reviewed
source: app/pages/mixer_rules.lua
---

# Mixer Rules

Edit how inputs contribute to outputs. Select a rule from the list to change its operation, routing and response.

## Where to find it

*Configuration* → *Setup* → *Mixer Rules*

Requires a running background task and a flight controller connection. Hidden below the *Advanced* user level.

## Settings

| Setting | What it does |
| --- | --- |
| Operation | None marks an unused rule; Set, Add and Multiply select how the rule combines with its output. |
| Input | Select a stabilized axis, RC command or receiver channel. Steering, Throttle and AUX 1–4 are listed by the receiver channel the channel map puts them on, for example *CH #1 (Steering)*, or by name when the map can't be read. Roll and pitch, which a car doesn't use, are listed only when a rule already reads one. |
| Output | Destination output for the rule: None, Servo 1–24 or Motor 1–4. Servo N is the servo of that number on the Servos page, on a PWM output, a bus channel or both. A servo with a name shows it, for example *Servo 1 (L AIL)*. |
| Offset | Rule offset, −2500 to 2500. |
| Weight / Weight (-) | Separate weights for positive and negative input, each −10,000 to 10,000 in the editor's raw scale. |
| Speed | Rule speed parameter, 0–60,000 in the editor's raw scale. |
| Curve | None or one of the eight Mixer curve slots. Edit its points under Curves. |
| Condition | None or one of the offered condition slots. |
| Role | None. The aircraft roles (Flap Compensation, Diff. Thrust Steering) are listed only when a loaded rule already carries one, so it can be cleared. |

## Notes

Saving an individual rule commits its changes to EEPROM. Rules are car-wide, not PID-profile settings. No reboot is requested by this page.

**Move and Delete act immediately:** moving writes both affected slots and queues an EEPROM commit; confirming Delete clears the slot and queues an EEPROM commit. They do not wait for the editor's Save action. Rule order affects how operations combine.

Use [Mixer](mixer_config.md) for shared stabilized-axis scaling and [Curves](curves.md) for curve shapes.

## Source

[Page implementation](../../../src/grsuite/app/pages/mixer_rules.lua). Menu conditions come from `app/menu_data.lua`.

*Reviewed against GRSuite Ethos 2.3.1 page and shared-runtime source; not radio-tested.*
