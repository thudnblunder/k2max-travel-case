# Keychron K2 Max (Plastic Frame) — Two-Half Slide-Over Travel Cases

5 complete, parametric, support-free 3D-printable travel case designs tailored specifically for the **Keychron K2 Max (Plastic Frame, stock OSA keycaps)**, engineered for the **Bambu Lab P2S (256 × 256 × 256 mm)** with a **0.6 mm Tungsten Carbide High Flow (TC HF) nozzle**.

Every design prioritizes a **clean, minimalist look**, uses **hidden/recessed magnets**, includes a **flush magnetic 2.4 GHz dongle + USB-C cable pod** on the left end, and protects the K2 Max's left-edge USB-C port and Win/Mac + 2.4G/BT switches via an internal relief channel.

---

## Step 0: Print the Fit-Check Ring First! (~12 min)
Before printing a full case, slice and print **`stl/00_fit_check_ring.stl`** in regular **PLA** (~12 minutes on a 0.6 mm HF nozzle).
- Slide it over your K2 Max to verify sliding friction and keycap clearance.
- Want it tighter or looser? Edit `CLR_XY` (default `0.70 mm` per side) in `scad/k2max_common.scad` and re-export.

---

## Recommended Bambu Studio Settings (P2S + 0.6 mm TC HF Nozzle)

| Setting | Recommended Value | Why |
|---|---|---|
| **Orientation** | **As exported (standing vertically on closed endcap, Z = 0)** | 100% support-free, maximum hoop strength against backpack crushing, clean flush seams |
| **Nozzle / Line Width** | 0.6 mm nozzle, **0.62–0.65 mm** line width | Shell walls are tuned to exact multiples of 0.625 mm for zero gap-fill rattle |
| **Layer Height** | **0.24 mm – 0.30 mm** | Crisp chamfers & fast prints (~2.5–4 hrs per full case) |
| **Wall Loops** | **4 walls** (3 walls for Design 2 flutes) | Solid crush-proof perimeter shells |
| **Infill** | **15% Gyroid** | Lightweight stiffening inside endwalls and magnet spines |
| **Supports** | **OFF (None needed!)** | Every single part is engineered support-free |
| **Brim** | **Outer Brim (5 mm)** on tall vertical sleeves | Prevents lifting/tipping on the tall 162–178 mm sleeves |
| **Seam Position** | **Back** or **Aligned** on inner/bottom edge | Keeps outer faces visually seamless |

### Best Filament Pairing (From Your Stock)
- **Main Shells & Dongle/Cable Pods:** **PLA Tough 2.0** — stiffest walls against backpack pressure + high impact resistance for drops + crisp sliding tolerances. *(Use **PETG** instead if the bag regularly sits in a hot car.)*
- **Design 3 Flush Lock Keys (`d3_flush_locks_x2.stl`):** **PETG** — printed flat on the bed for maximum tensile strength along the print lines.
- **Fit-Check Ring (`00_fit_check_ring.stl`):** Standard **PLA**.

---

## The 5 Designs at a Glance

| # | Design | Aesthetic / Mechanism | Parts (All fit on 1 P2S plate!) | 6×3 mm Magnets Needed |
|---|---|---|---|---|
| **1** | **Telescoping Armor Sleeve** | Sleek flush body + chamfered side accent spines; **16 mm internal telescoping overlap** + tactile detent bumps + hidden seam magnets | `d1_left_sleeve`, `d1_right_sleeve`, `d1_dongle_cable_pod` | **16** (8 seam + 8 pod) |
| **2** | **Corrugated Exoskeleton** | Rimowa-style **9-flute architectural armor ribs** (lightest & stiffest on 0.6 mm HF) + smooth side rails + lap-joint seal + hidden seam magnets & pins | `d2_left_sleeve`, `d2_right_sleeve`, `d2_dongle_cable_pod` | **16** (8 seam + 8 pod) |
| **3** | **Rugged Commuter + Flush T-Locks** | Beveled industrial shell + **2 flush recessed bow-tie lock keys** (zero snag, backpack-drop-proof) + **oversized 40 mm Pod** (cable + dongle + puller slot) | `d3_left_sleeve`, `d3_right_sleeve`, `d3_commuter_pod`, `d3_flush_locks_x2` | **20** (8 seam + 8 pod + 4 lock) |
| **4** | **Convertible Case → Wrist Rest** | Two-half slide-over case whose contoured top caps detach and click magnetically end-to-end into a **319 mm wide, 16 → 25.5 mm sloped ergonomic wrist rest** | `d4_left_base`, `d4_right_base`, `d4_left_wrist_cap`, `d4_right_wrist_cap`, `d4_dongle_cable_pod` | **40** (8 seam + 8 pod + 24 split-deck) |
| **5** | **Floating-Rail Minimalist Pill** | **Flagship clean look:** smooth rounded pill monolith, **zero external features**, internal floating bezel rails (+ optional 1 mm adhesive felt channels), 5.2 mm keycap dome | `d5_left_sleeve`, `d5_right_sleeve`, `d5_dongle_cable_pod` | **16** (8 seam + 8 pod) |

---

## Magnet Size & Customization
All pockets default to **6 × 3 mm neodymium disc magnets** (`MAG_D = 6.25`, `MAG_H = 3.20`), installed with a snug press-fit or a tiny drop of CA glue.
- **Have different magnet sizes (e.g., 5×2 mm, 6×2 mm, 8×3 mm)?** Open `scad/k2max_common.scad`, edit `MAG_D` and `MAG_H` at the top, and re-export in OpenSCAD (Nightly with Manifold backend).
- **Magnet polarity tip:** Glue all magnets into the **Left Sleeve** first with the same pole facing outward, then snap mating magnets onto them, mark the exposed backs with a Sharpie, and press them straight into the **Right Sleeve** and **Dongle Pod** so polarity can never get reversed!

---

## Project Layout
```
k2max-travel-case/
├── README.md
├── 3mf/           # 6 ready-to-slice full-plate 3MF files for Bambu Studio + parts/ subfolder
├── scad/          # Parametric OpenSCAD source files (edit k2max_common.scad once to update all 5!)
├── stl/           # 19 ready-to-slice binary STL files (verified manifold, Z=0 flat, P2S-fit)
└── renders/       # Exploded & desk-mode preview renders for all 5 designs
```

---

## Visual Previews

### 1. Telescoping Armor Sleeve
![Design 1 - Telescoping Armor Sleeve](renders/01_telescoping_armor_sleeve.png)

### 2. Corrugated Exoskeleton
![Design 2 - Corrugated Exoskeleton](renders/02_corrugated_exoskeleton.png)

### 3. Rugged Commuter + Flush T-Locks
![Design 3 - Rugged Commuter + Flush T-Locks](renders/03_commuter_toggle_bay.png)

### 4. Convertible Case → Ergonomic Wrist Rest
![Design 4 - Convertible Case Exploded](renders/04_convertible_wrist_rest.png)
![Design 4 - Desk Mode Wrist Rest](renders/04_desk_mode_wrist_rest.png)

### 5. Floating-Rail Minimalist Pill
![Design 5 - Floating-Rail Minimalist Pill](renders/05_floating_rail_minimalist.png)
