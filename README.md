# Centrifugal Pump Impeller Design & CFD

Design and CFD evaluation of a centrifugal pump impeller (Pumpiran 100–160, 1450 rpm), a group project (Group 12) for the Turbomachinery course.

Coursework from Mechanical Engineering at the University of Tehran.

## What was done
- Hydraulic design point taken near the catalogue best efficiency point (catalogue flow ≈137.5 m³/h, rounded to 140 m³/h for hand calculations; target head 6.6 m; efficiency ≈81%).
- Manual blade design by both single-arc and double-arc methods, documented step by step in the report.
- 3-D modelling and numerical design with CFturbo, followed by CFD evaluation in ANSYS CFX.

## Files
- `report/Project1.tex` — full report source (theory, single/double-arc design, CFturbo design, CFD)
- `Turbo_P1.m` — MATLAB theoretical impeller design calculations (converted from a `.mlx` Live Script; note it uses the design-point values stated at the top of the file)
- `projCAD.txt` — CFturbo-exported impeller geometry data (hub/shroud/blade coordinates)
- `spaceclaim_import.py` — ANSYS SpaceClaim (API V22) script used to import geometry files

## Running
Run `Turbo_P1.m` in MATLAB. The report compiles with a standard LaTeX distribution (figures referenced by the `.tex` are not included).

## Notes
CAD models (STEP/SolidWorks), CFturbo project files and ANSYS CFX mesh/result binaries (hundreds of MB) remain in Drive and are not hosted here. Other groups' reports found in the same Drive folder were excluded.
