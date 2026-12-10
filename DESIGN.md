# Herculon — Design Specification

## Concept

**Herculon** captures the quiet, tactile warmth of a 1970s walnut-paneled basement den after midnight: woven tobacco-stripe olefin upholstery, a single drip-glaze tungsten lamp casting soft golden pools across dark woodgrain, a spinning vinyl LP beside a glowing amber stereo dial, and steady rain tapping against Venetian-blinded glass.

## Color Architecture (Base24 — Moodring Studio)

All 24 canonical slots in `herculon-base24.yaml` mirror `colors.toml` with zero drift:

- **Neutral ramp (`base00`–`base07`, `base10`–`base11`):**
  - `base00` Dark Walnut Paneling (`#131007`) anchors terminals, bars, and popups; `base10` (`#0D0A04`) and `base11` (`#080602`) deepen recess layers; `base01` (`#1B0D00`) and `base02` (`#614210`) separate elevated surfaces and selections.
  - `base03` Aged Brass Seam (`#957039`) holds muted chrome and comments comfortably legible while keeping primary prose clear.
  - `base04`–`base07` climb from Woven Linen Shade (`#BB9561`) through Warm Lamp Cream (`#E7BD87`) to Tungsten Shade Glow (`#FDDAA5`) and Soft Bulb Ivory (`#F9D3A0`).
- **Tobacco-stripe & lamp-glow accents (`base08`–`base0F`, `base12`–`base17`):**
  - **Tungsten Lamp Glow (`#F69501`)**, **Brass Finial Gold (`#C59524`)**, and **Harvest Gold Thread (`#E2B52B`)** carry active borders, focus states, and highlights.
  - **Burnt Umber (`#8B512F`)**, **Ochre Yarn (`#B2853D`)**, **Olive Tobacco (`#8B721D`)**, **Deep Amber Ashtray (`#D17C00`)**, and **Walnut Armrest (`#805C41`)** keep syntax and telemetry unified in warm 1970s analog earth tones.

## Surface & Window Presentation

- `hyprland.lua` pairs `3px` active borders (`#F69501` → `#C59524` at 45°) with `8px` rounding, low-noise dark blur (`size = 8`, `passes = 2`), deep walnut drop shadows, and weighted analog-detent window animations (`herculonSettle`).
- `shell.toml` configures dark walnut popups (`0.96–0.98` alpha), Tobacco Cushion selections (`#614210`) with Soft Bulb Ivory text (`#F9D3A0`), and warm rust error contrast (`#AA7146` / `#96582F`) on Polkit and Lock dialogs.
- `btop.theme`, `gtk.css`, `chromium.theme`, and `keyboard.rgb` project the exact Base24 palette across system monitoring, GTK 3/4 apps, browser chrome, and keyboard backlighting.
