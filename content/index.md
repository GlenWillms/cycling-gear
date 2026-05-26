---
title: Cycling Gear
tags: [cycling]
---

# Cycling Gear

A reference for the connected device ecosystem across two bikes — specs, connectivity, and how everything talks to everything else.

## Bikes

- [[Canyon Grizl CF 8 Di2]] — carbon gravel/adventure bike with Shimano GRX Di2 electronic shifting
- [[Transition Relay Alloy PNW]] — aluminium enduro e-MTB with Fazua Ride 60 motor
- [[Peloton Bike+]] — indoor smart bike with native Apple Watch GymKit integration

## Network Overview

- [[Cycling PAN]] — device network for the Canyon: sensors, head unit, watch, audio, and protocol map
- [[Relay PAN]] — device network for the Transition Relay
- [[Peloton PAN]] — device network for the Peloton: direct Watch ↔ bike via GymKit, no phone or headphones

## Components

| Device | Type |
|--------|------|
| [[Garmin Edge MTB]] | GPS head unit |
| [[Shimano GRX Di2]] | Electronic groupset |
| [[Shimano Di2]] | Di2 platform overview |
| [[Favero Assioma Pro MX]] | Power meter pedals |
| [[Garmin Varia RTL515]] | Radar tail light |
| [[Watchlink]] | ANT+ → Bluetooth bridge |
| [[Schwalbe G-One RX]] | Gravel tires (Canyon) |
| [[Schwalbe Magic Mary]] | Enduro front tire (Relay) |
| [[Schwalbe Big Betty]] | Enduro rear tire (Relay) |
| [[Fazua Ride 60]] | E-MTB motor system |

## Wearables

| Device | Type |
|--------|------|
| [[Apple Watch Ultra 1]] | GPS sports watch |
| [[iPhone 16 Pro Max]] | Smartphone |
| [[Shokz OpenRun Pro 2]] | Bone conduction headphones |

## Protocols

| Protocol | Role |
|----------|------|
| [[ANT+]] | Sensor → head unit (power, gear, radar, motor) |
| [[Bluetooth LE]] | Head unit bridge → Apple Watch; Watch ↔ iPhone |
| [[Bluetooth Classic]] | Audio streaming — iPhone → Shokz |
| [[GPS]] | Position and elevation — Garmin Edge MTB, Apple Watch Ultra 1 |
| [[E-TUBE]] | Shimano Di2 internal wired bus |
| [[GymKit]] | Direct Apple Watch ↔ Peloton Bike+ connection |
