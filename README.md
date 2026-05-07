# Nikon Z6 II Dedicated L-Bracket

Parametric `OpenSCAD` model for a Nikon Z6 II dedicated L-bracket, rebuilt around the proportions used by commercial Arca-compatible plates.

This version was redesigned using the Nikon Z6 II body dimensions:

- `134 x 100.5 x 69.5 mm`

and the general envelope published for comparable products such as:

- Leofoto `LPN-Z7`: `102 x 38 x 81 mm`
- Sunwayfoto `PNLO-Z6II`: `110 x 39 x 81 mm`
- SmallRig `2947`: modular design with a larger overall published footprint

## Model Intent

The goal of this model is to match the layout logic of a dedicated camera L-bracket more closely than a generic printable bracket:

- Narrow Arca-style base plate
- Upright mounted tight to the camera side
- Battery door relief in the base
- Cable / port access window in the upright
- Portrait and landscape Arca mounting
- Anti-twist registration features

## Files

- Main model: [z62_l_bracket.scad](/Users/stepviewmaifu/codex/cad/z62_l_bracket/z62_l_bracket.scad)
- Documentation: [README.md](/Users/stepviewmaifu/codex/cad/z62_l_bracket/README.md)

## Current Envelope

The bracket is currently modeled around these overall target dimensions:

- Plate length: `106 mm`
- Plate width: `39 mm`
- Upright height: `82 mm`

These values are meant to land near the reference products rather than replicate any one commercial part exactly.

## Main Parameters

The most useful values to tune in [z62_l_bracket.scad](/Users/stepviewmaifu/codex/cad/z62_l_bracket/z62_l_bracket.scad) are:

- `plate_length`
- `plate_width`
- `upright_height`
- `sensor_center_from_left`
- `battery_cutout_x0` / `battery_cutout_x1`
- `port_window_y0` / `port_window_y1`
- `port_window_z0` / `port_window_z1`

## Exporting STL

1. Open [z62_l_bracket.scad](/Users/stepviewmaifu/codex/cad/z62_l_bracket/z62_l_bracket.scad) in `OpenSCAD`
2. Render with `F6`
3. Export with `File -> Export -> Export as STL`

## Important Note

This is still a custom editable model, not a scan-derived or factory-drawing-exact replica of the products referenced above.

Before real use, you should still verify:

- tripod socket position
- battery door swing
- side port clearance
- screen clearance
- Arca clamp fit
- anti-twist contact points

Do not trust the part with expensive equipment until fit and clamp security have been tested on the actual camera.

## Nail hole
Please make it by yourself for now.
