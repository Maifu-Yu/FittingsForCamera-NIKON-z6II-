# Nikon Z6 II L-Bracket for 3D Printing

Parametric `OpenSCAD` model for a 3D-printable L-bracket quick release plate for the Nikon Z6 II.

This design is intended as a practical starting point for a custom camera bracket that supports both:

- Landscape mounting
- Portrait mounting

The model uses an Arca-style male dovetail on the bottom and on the left-side upright, so the camera can be clamped in either orientation with a compatible tripod head.

## Files

- Main model: [z62_l_bracket.scad](/Users/stepviewmaifu/codex/cad/z62_l_bracket/z62_l_bracket.scad)
- Documentation: [README.md](/Users/stepviewmaifu/codex/cad/z62_l_bracket/README.md)

## Features

- Parametric `OpenSCAD` design for easy dimension changes
- Bottom Arca-style dovetail for landscape shooting
- Side Arca-style dovetail for portrait shooting
- Slotted `1/4"-20` camera mounting hole for adjustment
- Small anti-twist lips to reduce rotation on the camera base
- Side cutout to reduce weight and leave some cable clearance

## Design Assumptions

This model assumes:

- The target camera is a Nikon Z6 II
- A metal `1/4"-20` camera screw will be added after printing
- The part will be used with an Arca-compatible clamp
- Final dimensions may need small adjustments based on your camera body, clamp tolerance, and accessory setup

This is not a reverse-engineered production-grade bracket from official factory drawings. It is a printable, editable custom design meant for iteration.

## Key Parameters

The most useful values to tune in [z62_l_bracket.scad](/Users/stepviewmaifu/codex/cad/z62_l_bracket/z62_l_bracket.scad) are:

- `camera_base_length`
- `camera_base_width`
- `upright_height`
- `upright_clearance_from_body`
- `screw_slot_length`
- `side_rail_length`

You may also want to adjust the anti-twist lips and side clearance if your setup includes:

- A half case
- A cage
- HDMI cables
- A remote release cable
- Other side-mounted accessories

## Exporting STL

1. Open [z62_l_bracket.scad](/Users/stepviewmaifu/codex/cad/z62_l_bracket/z62_l_bracket.scad) in `OpenSCAD`
2. Render the full model with `F6`
3. Export with `File -> Export -> Export as STL`

## Recommended Print Settings

- Material: `PETG`, `ABS`, or `PA-CF`
- Avoid standard `PLA` for long-term load-bearing use
- Layer height: `0.2 mm`
- Walls/perimeters: `5+`
- Infill: `40%` to `70%`

Suggested print orientation:

- Print with the base plate flat on the bed for easier setup
- If upright strength is the priority, print in an orientation that better aligns layer lines with the vertical load path, and add supports as needed

## Fit Checks Before Real Use

Before mounting the camera on a tripod, verify:

- The usable flat area on the camera bottom
- Battery door clearance
- Side port door clearance
- Cable bend space on the left side
- Arca clamp fit and holding force
- Resistance to twisting under light hand load

Test with the camera unloaded first, then gradually validate real-world use.

## Safety Note

3D-printed camera support parts carry risk. Material choice, print quality, clamp tolerance, and camera load all matter.

Use this model at your own risk, and do not trust it with valuable equipment until you have verified fit, strength, and clamp security yourself.
