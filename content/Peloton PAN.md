# Peloton Personal Area Network

A reference document describing the connected device ecosystem used while riding the [[Peloton Bike+]].

---

## Network Diagram

```mermaid
graph TB
    subgraph Bike["🏠 Peloton Bike+"]
        Peloton["Peloton Bike+\nIndoor Smart Bike"]
    end

    subgraph Wrist["Wrist"]
        Watch["Apple Watch Ultra 1"]
    end

    subgraph Pocket["Nearby"]
        iPhone["iPhone 16 Pro Max"]
    end

    Shokz["Shokz OpenRun Pro 2\nBone Conduction Headphones"]
    Internet["Peloton Cloud\n(Classes & Leaderboard)"]

    Peloton -- "GymKit (BLE)\nCadence, Output, Calories" --> Watch
    Watch   -- "GymKit (BLE)\nHeart Rate"                --> Peloton
    Watch   -- "Bluetooth"                               --> iPhone
    iPhone  -- "Bluetooth (A2DP)"                        --> Shokz
    Peloton -- "Wi-Fi"                                   --> Internet
```

---

## Components

### Peloton Bike+

The bike. 24-inch rotating touchscreen, belt drive, magnetic resistance with auto-follow, and GymKit integration for direct Apple Watch connectivity. Streams live and on-demand classes over Wi-Fi.

| Attribute | Detail |
|-----------|--------|
| Resistance | Magnetic, 100 levels, auto-follow |
| Drive | Belt drive |
| Connectivity | Wi-Fi, Bluetooth 5.0, ANT+ |
| Apple Watch | [[GymKit]] — direct bidirectional connection |

---

### Apple Watch Ultra 1

Connects directly to the [[Peloton Bike+]] via [[GymKit]] — no bridge device required. Receives cadence, output (watts), calories, and distance from the bike; sends heart rate back to the bike's display.

| Protocol | Direction | Data |
|----------|-----------|------|
| [[GymKit]] (Bluetooth LE) | Bike → Watch | Cadence, output, calories, distance |
| [[GymKit]] (Bluetooth LE) | Watch → Bike | Heart rate |
| Bluetooth | Watch ↔ iPhone | Sync, notifications |

---

### iPhone 16 Pro Max

Stays nearby (desk, shelf) rather than in a jersey pocket. Syncs Watch workout data post-ride and routes audio to the [[Shokz OpenRun Pro 2]].

---

### Shokz OpenRun Pro 2

Connected to the [[iPhone 16 Pro Max]] via Bluetooth for music or podcasts during a ride. The open-ear design means the Peloton's built-in speakers remain audible through the headphones — instructor cues are not blocked.

---

## Protocol Summary

| Protocol | Frequency | Used By |
|----------|-----------|---------|
| [[GymKit]] | Bluetooth LE (2.4 GHz) | Peloton Bike+ ↔ Apple Watch Ultra 1 |
| [[Bluetooth LE]] | 2.4 GHz | Watch ↔ iPhone |
| [[Bluetooth Classic]] (A2DP) | 2.4 GHz | iPhone → Shokz |
| Wi-Fi | 2.4 / 5 GHz | Peloton Bike+ → class streaming |

---

## Data Flow Summary

```
Peloton Bike+ ──GymKit (BLE)──► Apple Watch Ultra 1 ──BT──► iPhone 16 Pro Max ──BT──► Shokz OpenRun Pro 2
    ▲                                    │
    └── Heart Rate (GymKit) ────────────┘
    
Peloton Bike+ ──Wi-Fi──► Peloton Cloud (classes, leaderboard, workout upload)
```

---

## Key Difference from Outdoor Bikes

On the [[Canyon Grizl CF 8 Di2]] and [[Transition Relay Alloy PNW]], the [[Watchlink]] bridges ANT+ sensor data to the Watch because ANT+ sensors are universal but the Watch has no ANT+ radio. The Peloton eliminates this entirely — GymKit is a direct, native connection with no intermediate hardware. The Watch receives richer, more accurate data (from the bike's calibrated power system) with fewer moving parts.
