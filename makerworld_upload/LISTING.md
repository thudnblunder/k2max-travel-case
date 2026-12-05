# MakerWorld Upload Package — Keychron K2 Max Travel Cases (5 Designs)

Everything in `makerworld_upload/` is ready to drag-and-drop into **MakerWorld → Upload Model**.

> **Important MakerWorld Requirement:** MakerWorld requires **at least 1 real photograph of a physical print** to publish a Print Profile (CAD renders alone are not enough to publish a profile). Snap 1–2 quick photos of your printed **Design #5** with your Keychron K2 Max and set one as the cover photo alongside the renders in `images/`.

---

## 1. Model Metadata (Copy & Paste)

* **Model Name:**
  `Keychron K2 Max (Plastic Frame) 2-Half Magnetic Travel Cases — 5 Designs + Dongle/Cable Pod`

* **Category:**
  `Gadgets` → `Tech` *(or `Computer & Office` → `Keyboard Accessories`)*

* **Tags (copy individually):**
  `Keychron`, `K2 Max`, `keyboard case`, `travel case`, `mechanical keyboard`, `75 percent keyboard`, `magnetic case`, `backpack case`, `dongle holder`, `wrist rest`, `Bambu Lab`, `0.6mm nozzle`, `no supports`, `OpenSCAD`, `parametric`

* **Recommended License:**
  `Standard Digital File License` *(or `CC BY-SA 4.0` if you want community remixes of the `.scad` files)*

* **GitHub Source Link:**
  `https://github.com/thudnblunder/k2max-travel-case`

---

## 2. Model Description (Copy & Paste into MakerWorld)

### Overview
A collection of **5 support-free, two-half slide-over travel cases** engineered specifically for the **Keychron K2 Max (Plastic Frame, stock OSA keycaps)** so you can throw it in a backpack without bending switches, scratching the frame, or accidentally flipping the power switch on.

Every design prints **vertically on a 256 × 256 mm build plate** (tested on a **Bambu Lab P2S** with a **0.6 mm TC HF nozzle**), requires **zero supports**, and includes a matching **flush magnetic 2.4 GHz Dongle & USB-C Cable Pod** that clicks cleanly onto the left end.

*(Verified real-world fit on Design #5 with a plastic-frame Keychron K2 Max and stock OSA keycaps!)*

---

### Shared Engineering Details
* **Exact K2 Max Plastic Frame Fit:** `311.54 × 121.54 mm`, following the `5°` wedge profile (`32.06 → 41.54 mm`) with `0.70 mm` per-side sliding clearance and a **`3.8–4.9 mm` protective air dome** above the stock OSA keycaps.
* **Left-Edge Switch Guard:** An internal relief recess on the left endwall prevents the sleeve from snagging or flipping the USB-C port, Win/Mac switch, or 2.4G/Cable/BT toggle inside your backpack.
* **Thin-Walled Magnetic Dongle & USB-C Cable Pod (~45–65 g):** Attaches cleanly to the left endwall via 4 hidden `6 × 3 mm` magnets + 2 alignment pins. Holds your **2.4 GHz USB-A receiver** in a dedicated cradle plus a coiled **USB-C cable** — pop it off anytime without even removing the keyboard!
* **Lightweight v2 Geometry:** Slim `1.90 mm` (3-perimeter) closed-box walls with support-free `40°` localized center-seam magnetic clasps cut filament usage by **~55%** (~350–475 g total) while keeping full closed-box crush stiffness.

---

### Choose Your Design (All 5 Included!)
1. **Design #1 — Telescoping Armor Sleeve (~365 g):** Clean silhouette with a `14 mm` hidden internal telescoping slip-joint, subtle tactile detent bumps, and 4 pairs of hidden seam magnets.
2. **Design #2 — Corrugated Exoskeleton (~380 g):** Rimowa-style 9-flute longitudinal ribs over a thin `1.45 mm` skin—lightest & stiffest continuous perimeter print on a 0.6 mm nozzle.
3. **Design #3 — Rugged Commuter + Flush T-Locks (~455 g):** Faceted beveled `2.4 mm` shell with **2 flush recessed bow-tie mechanical lock keys** (print flat in PETG so halves can never pop open in a drop) + oversized `38 mm` pod with extra puller/adapter slot.
4. **Design #4 — Convertible Case → Ergonomic Wrist Rest (~405 g):** Two-half travel case whose contoured top caps detach and snap magnetically end-to-end into a **`319 mm` wide, `16 → 25.5 mm` sloped wrist rest** matched to the K2 Max's tall front bezel.
5. **Design #5 — Floating-Rail Minimalist Pill (~410 g, Print-Verified!):** Smooth pill monolith with zero protruding hardware, a sculpted magnetic waist swell, internal floating bezel rails, `4.9 mm` keycap dome, and optional `0.9 mm` recessed channels for 1 mm adhesive felt strips.

> **Start with the 8-minute Fit-Check Ring (`00_fit_check_ring.3mf`)** in cheap PLA to confirm exact sliding friction on your printer before printing a full case!

---

### Bill of Materials (BOM)
* **Neodymium Disc Magnets (`6 × 3 mm`):**
  * Designs #1, #2, #5: **16 magnets** (8 seam + 8 dongle pod)
  * Design #3: **20 magnets** (8 seam + 8 dongle pod + 4 flush locks)
  * Design #4: **40 magnets** (8 seam + 8 dongle pod + 24 split-deck)
* **Optional:** Tiny drop of CA (super) glue per pocket *(note: let CA glue cure open for 30–60 min with airflow before inserting your keyboard to prevent matte-plastic fumes/bloom)*.
* **Optional (Design #5):** `8 mm` / `10 mm` wide × `1 mm` thick peel-and-stick felt tape for velvet-lined zero-rattle glide.

---

### Recommended Print Settings (Bambu Lab P2S / X1 / P1 / A1)
* **Filament:** **PLA Tough 2.0** (recommended for stiffness + drop toughness) or **PETG** (for hot-car heat resistance & Design #3's flat-printed flush lock keys).
* **Nozzle:** Tuned for **0.6 mm HF** (`0.62–0.65 mm` line width), also prints great on **0.4 mm** (`4–5 walls`).
* **Layer Height:** `0.24 – 0.30 mm` (0.6 mm nozzle) or `0.20 mm` (0.4 mm nozzle)
* **Wall Loops:** `3–4`
* **Infill:** `15% Gyroid`
* **Supports:** **OFF (None required!)**
* **Brim:** **Outer Brim `5 mm`** recommended for the tall vertical sleeves (`165–175 mm` Z-height).
* **Magnet Fit Tip:** On a 0.6 mm nozzle, the `6.25 mm` pockets print as a snug press-fit for `6 × 3 mm` magnets. If you prefer a looser glue-in fit, set **X-Y Hole Compensation** to `+0.10 mm` or `+0.15 mm`.

### Parametric Customization
Full OpenSCAD source files are included in `k2max_all_stls_and_scad.zip`. Edit `MAG_D`, `MAG_H`, or `CLR_XY` in `scad/k2max_common.scad` once to adapt all 5 designs to any magnet size or clearance preference!

---

## 3. Files Ready to Upload

* **Cover + Gallery Images (`makerworld_upload/images/`):**
  * Add 1–2 real photos of your printed **Design #5** FIRST!
  * `01_hero_d5_minimalist_assembled.png` through `08_magnetic_dongle_cable_pod_interior.png` (all crisp `1600 × 1200` 4:3 renders)
* **Print Profiles (`makerworld_upload/print_profiles/`):**
  * Note: For MakerWorld **Print Profiles**, open each `.3mf` in **Bambu Studio**, pick your exact **P2S 0.6 mm HF** printer/filament/brim preset, click **File → Save Project As (.3mf)** so Bambu Studio embeds the official P2S slicer settings & thumbnail, then upload those saved project `.3mf` files as Print Profiles!
  * `00_fit_check_ring.3mf`
  * `01_telescoping_armor_sleeve_PLATE.3mf`
  * `02_corrugated_exoskeleton_PLATE.3mf`
  * `03_commuter_toggle_bay_PLATE.3mf`
  * `04_convertible_wrist_rest_PLATE.3mf`
  * `05_floating_rail_minimalist_PLATE.3mf`
* **Raw Model Files (`makerworld_upload/k2max_all_stls_and_scad.zip`):**
  * Contains all 19 verified STLs + all 7 parametric `.scad` source files.
