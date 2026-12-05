# Keychron K2 Max (Plastic Frame) — Two-Half Slide-Over Travel Cases (v2 Lightweight)

5 complete, parametric, support-free 3D-printable travel case designs tailored specifically for the **Keychron K2 Max (Plastic Frame, stock OSA keycaps)**, engineered for the **Bambu Lab P2S (256 × 256 × 256 mm)** with a **0.6 mm Tungsten Carbide High Flow (TC HF) nozzle**.

> **Lightweight v2 Revision:** Cuts **47–58% of filament & backpack weight** (~350–475 g per full case vs ~720–930 g in `v1-heavy-duty`) using thin-walled `1.90 mm` (3-perimeter) closed-box shells, support-free `40°` localized center-seam magnet clasps, and thin-walled hollowed magnetic dongle/cable pods (~50 g vs ~170 g). *(Original heavy-duty `v1` is preserved at Git tag `v1-heavy-duty`.)*

---

## Step 0: Print the Fit-Check Ring First! (~8 min)
Before printing a full case, import **`3mf/00_fit_check_ring.3mf`** into Bambu Studio and print in regular **PLA** (~8 minutes on a 0.6 mm HF nozzle).
- Slide it over your K2 Max to verify sliding friction and keycap clearance.
- Want it tighter or looser? Edit `CLR_XY` (default `0.70 mm` per side) in `scad/k2max_common.scad` and re-export.

---

## Recommended Bambu Studio Settings (P2S + 0.6 mm TC HF Nozzle)

| Setting | Recommended Value | Why |
|---|---|---|
| **Import File** | **`3mf/*_PLATE.3mf`** (choose *Import Geometry Only*) | All parts pre-arranged as separate named objects on the 256 × 256 mm P2S plate |
| **Orientation** | **As exported (standing vertically on closed endcap, Z = 0)** | 100% support-free, maximum hoop strength against backpack crushing, clean flush seams |
| **Nozzle / Line Width** | 0.6 mm nozzle, **0.62–0.65 mm** line width | Main walls (`1.90 mm`) print as 3 exact solid perimeters with zero gap-fill rattle |
| **Layer Height** | **0.24 mm – 0.30 mm** | Crisp `40°` magnet-clasp flares & fast ~1.5–2.5 hr prints |
| **Wall Loops** | **3–4 walls** | Solid perimeter walls; localized seam clasps fill cleanly |
| **Infill** | **15% Gyroid** | Lightweight fill inside localized seam magnet clasps |
| **Supports** | **OFF (None needed!)** | Every flare and taper is ≤ 40° support-free |
| **Brim** | **Outer Brim (5 mm)** on tall vertical sleeves | Prevents lifting/tipping on 165–175 mm tall sleeves |

### Best Filament Pairing
- **Main Shells & Dongle/Cable Pods:** **PLA Tough 2.0** — stiffest walls against backpack pressure + high impact resistance for drops + crisp sliding tolerances. *(Use **PETG** if the bag regularly sits in a hot car.)*
- **Design 3 Flush Lock Keys (`d3_flush_locks_x2`):** **PETG** — printed flat on the bed for maximum tensile strength along the print lines.
- **Fit-Check Ring (`00_fit_check_ring.3mf`):** Standard **PLA**.

---

## The 5 Designs at a Glance (v2 Lightweight)

| # | Design | v2 Volume (vs v1) | Est. Filament | Ready-to-Import Plate | 6×3 mm Magnets |
|---|---|---|---|---|---|
| **1** | **Telescoping Armor Sleeve** — `14 mm` internal slip-joint + sculpted magnetic waist clasps + tactile detents | `308 cm³` (**−58%**) | **~350–380 g** | `3mf/01_telescoping_armor_sleeve_PLATE.3mf` | **16** (8 seam + 8 pod) |
| **2** | **Corrugated Exoskeleton** — `1.45 mm` skin + 9 Rimowa-style longitudinal flutes + waist clasps & shear pins | `320 cm³` (**−58%**) | **~365–395 g** | `3mf/02_corrugated_exoskeleton_PLATE.3mf` | **16** (8 seam + 8 pod) |
| **3** | **Rugged Commuter + Flush T-Locks** — Faceted `2.4 mm` shell + sculpted waist + 2 flush PETG bow-tie locks + 38 mm commuter pod | `383 cm³` (**−51%**) | **~435–475 g** | `3mf/03_commuter_toggle_bay_PLATE.3mf` | **20** (8 seam + 8 pod + 4 lock) |
| **4** | **Convertible Case → Wrist Rest** — Two-half travel case whose top caps snap into a `319 mm`, `16 → 25.5 mm` sloped wrist rest | `342 cm³` (**−47%**) | **~390–425 g** | `3mf/04_convertible_wrist_rest_PLATE.3mf` | **40** (8 seam + 8 pod + 24 split) |
| **5** | **Floating-Rail Minimalist Pill** — Sculpted smooth pill monolith + ergonomic waist swell + internal floating bezel rails & felt channels | `344 cm³` (**−56%**) | **~395–425 g** | `3mf/05_floating_rail_minimalist_PLATE.3mf` | **16** (8 seam + 8 pod) |

---

## Magnet Size & Customization
All pockets default to **6 × 3 mm neodymium disc magnets** (`MAG_D = 6.25`, `MAG_H = 3.20`).
- **Have different magnet sizes?** Edit `MAG_D` and `MAG_H` at the top of `scad/k2max_common.scad` and re-export in OpenSCAD (Nightly with Manifold backend).
- **Polarity tip:** Glue all magnets into the **Left Sleeve** first with the same pole facing outward, snap mating magnets onto them, mark the exposed backs with a Sharpie, and press them into the **Right Sleeve** and **Dongle Pod**.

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

## Visual Previews (v2 Lightweight)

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
