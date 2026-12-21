# TR-1um KLayout Technology Package

The **TR-1um KLayout Technology Package** provides complete technology integration, parametric cells (PCells), pre-built GDSII standard libraries, and comprehensive physical verification (DRC and LVS) rule decks for the OpenSUSI TR-1um 1µm CMOS open-source PDK (manufactured on the Tokai Rika IP62 process).

---

# Table of Contents
- [Overview](#overview)
- [Folder & File Structure](#folder--file-structure)
- [Technology & Display Configuration](#technology--display-configuration)
  - [Technology Definition (`TR-1um.lyt`)](#technology-definition-tr-1umlyt)
  - [Layer Properties (`TR-1um.lyp`)](#layer-properties-tr-1umplyp)
  - [Package Metadata & Settings (`grain.xml`, `klayoutrc`)](#package-metadata--settings-grainxml-klayoutrc)
- [Parametric Cells (PCells)](#parametric-cells-pcells)
  - [Supported Devices](#supported-devices)
  - [Interconnect & Contacts](#interconnect--contacts)
- [Standard GDSII Libraries](#standard-gdsii-libraries)
- [Physical Verification Workflows](#physical-verification-workflows)
  - [Design Rule Check (DRC)](#design-rule-check-drc)
  - [Layout Versus Schematic (LVS) & SVS](#layout-versus-schematic-lvs--svs)
  - [Batch Automation & Exit Status](#batch-automation--exit-status)
- [Related Documentation](#related-documentation)
- [License](#license)

---

## Overview

The TR-1um PDK supports two complementary design and verification paradigms:

1. **Drawing Layer Flow (Full-Custom Design):**  
   Designers work with a simplified, intuitive set of drawing layers (`AP`, `AN`, `AR`, `AC`, `GC`, `GR`, `WN`, `CO`, `M1`, `V1`, `M2`, `PO`). Complex photolithography implant masks and device recognition layers are derived automatically, enabling rapid layout design of standard cells, analog blocks, and custom digital circuits.
2. **Mask Layer Flow (IP62 Foundry Sign-Off):**  
   Full physical verification against the 20 physical manufacturing mask layers required by Tokai Rika's IP62 process (`PSUB`, `NW`, `HVNW`, `L`, `NF`, `PF`, `CL`, `PBE`, `NBE`, `SG`, `PM`, `NM`, `R`, `PSD`, `NSD`, `CONT`, `M1`, `TC`, `M2`, `PRO`).
3. **Mask Data Preparation (MDP):**  
   Automated synthesis that transforms Drawing Layer GDS layouts into foundry-ready IP62 manufacturing mask layouts.

---

## Folder & File Structure

```text
libs.tech/klayout/
 ┣ 📜 grain.xml                    KLayout Salt package grain metadata
 ┣ 📜 klayoutrc                    KLayout configuration and visual preset defaults
 ┣ 📜 README.md                    This documentation
 ┣ 📁 tech/                        Core technology and verification definitions
 ┃  ┣ 📜 TR-1um.lyt                KLayout technology specification (DBU, LEF/DEF, connectivity)
 ┃  ┣ 📜 TR-1um.lyp                Visual layer property mapping (colors, stipples, visibility)
 ┃  ┣ 📁 drc/                      DRC rule decks and MDP utilities
 ┃  ┃  ┣ 📜 run.drc                Top-level DRC deck for Drawing layer layouts
 ┃  ┃  ┣ 📜 run_IP62.drc           Top-level DRC deck for IP62 Mask layouts
 ┃  ┃  ┣ 📜 run_mdp.drc            Mask Data Preparation deck (Drawing -> IP62 Mask)
 ┃  ┃  ┣ 📜 MDP_TR-1um_to_IP62.py  Command-line wrapper for automated MDP export
 ┃  ┃  ┣ 📜 run_tile.drc           Multi-threaded tiled DRC deck for large layouts
 ┃  ┃  ┣ 📜 drc.lydrc              KLayout macro definition for Drawing DRC menu
 ┃  ┃  ┣ 📜 drc_IP62.lydrc         KLayout macro definition for IP62 DRC menu
 ┃  ┃  ┣ 📜 README.md              Detailed DRC and MDP usage guide
 ┃  ┃  ┗ 📁 IP62/                  Category-specific IP62 mask DRC sub-decks (00 to 10)
 ┃  ┣ 📁 lvs/                      LVS and SVS rule decks
 ┃  ┃  ┣ 📜 run.lvs                Top-level LVS deck for Drawing layer layouts
 ┃  ┃  ┣ 📜 run_svs.lvs            Schematic-vs-Schematic (SVS) comparison deck
 ┃  ┃  ┣ 📜 lvs.lylvs              KLayout macro definition for LVS menu
 ┃  ┃  ┣ 📜 flatten_generated_pins.rb  Ruby utility to flatten pin subcircuits
 ┃  ┃  ┣ 📜 README.md              Detailed LVS and SVS usage guide
 ┃  ┃  ┗ 📁 IP62/                  IP62 mask layer LVS extraction and comparison decks
 ┃  ┣ 📁 pymacros/                 KLayout startup plugins
 ┃  ┃  ┗ 📜 TR-1um_libraries.lym   Startup macro registering GDS libraries into KLayout browser
 ┃  ┗ 📁 python/cells/             Python PCell definitions (TR-1um PCell library)
 ┃     ┣ 📜 __init__.py            PCell library class (`tr_1um`) and registration
 ┃     ┣ 📜 fet.py                 MOSFET PCells (`fet_n`, `fet_p`)
 ┃     ┣ 📜 diode.py               Diode PCells (`diode_n`, `diode_p`)
 ┃     ┣ 📜 resistor.py            Resistor PCells (`res_diff`, `res_poly`)
 ┃     ┣ 📜 capacitor.py           Capacitor PCell (`moscap` / CSIO)
 ┃     ┣ 📜 cont.py                Contact PCells (`cont_g`, `cont_n`, `cont_p`)
 ┃     ┣ 📜 via.py                 Via PCells (`via_1`)
 ┃     ┣ 📜 layers_def.py          GDS layer numbers and data types
 ┃     ┣ 📜 rules_def.py           Geometric design rules applied in PCell layout generation
 ┃     ┗ 📜 util.py                Geometric drawing helpers and calculation routines
 ┗ 📁 tr1um-libraries/             Pre-built GDSII standard libraries
    ┣ 📜 TR-1um_STDCELL.gds        11-track standard cell library
    ┣ 📜 TR-1um_ESD.gds            ESD protection structures and I/O cells
    ┣ 📜 TR-1um_frame_25x25.gds    2.5 mm × 2.5 mm shuttle test chip frame
    ┣ 📜 TR-1um_Characters1.gds    Alphanumeric character and labeling cell library (Set 1)
    ┗ 📜 TR-1um_Characters2.gds    Alphanumeric character and labeling cell library (Set 2)
```

---

## Technology & Display Configuration

### Technology Definition (`TR-1um.lyt`)
`tech/TR-1um.lyt` defines the core environment parameters for KLayout:
- **Database Unit (DBU):** Set to `0.001` (1 nm manufacturing grid).
- **Layer Properties Link:** Directly references `TR-1um.lyp`.
- **LEF/DEF Import Engine:** Automatically maps routing layers, pins, obstructions, blockages, and cell outlines during digital P&R layout import, using the `VIA_` prefix for generated via cells.
- **Electrical Connectivity:** Establishes cross-layer connectivity models (`DIFF ↔ CO ↔ M1 ↔ TC ↔ M2`) used by the netlist tracer and marker browser.

### Layer Properties (`TR-1um.lyp`)
`tech/TR-1um.lyp` assigns distinctive colors, border widths, and stipple patterns to all Drawing Layers (Cat-1 to Cat-9) and IP62 Mask Layers (Cat-0 to Cat-10). It ensures visual distinction between active diffusion, polysilicon gates, metal routing levels, contacts, vias, and pad openings.

### Package Metadata & Settings (`grain.xml`, `klayoutrc`)
- **`grain.xml`:** Declares package metadata under the KLayout Salt package manager schema (`OpenSUSI-TR-1um`, version 1.0, Apache 2.0 license).
- **`klayoutrc`:** Configures recommended GUI display parameters, high-resolution rendering, ruler snap settings, and color palette presets.

---

## Parametric Cells (PCells)

The package includes a comprehensive Python-based PCell library registered in KLayout as **`TR-1um`**. All PCells automatically follow DRC rules (defined in `rules_def.py`) and generate clean Drawing Layer geometry.

### Supported Devices

| PCell Name | Python Class | Category | Description | Primary Parameters |
| :--- | :--- | :--- | :--- | :--- |
| `fet_n` | `nfet` | MOSFET | 5V N-channel MOSFET in P-substrate | Width (`w`), Length (`l`), fingers, dummy gates, substrate taps |
| `fet_p` | `pfet` | MOSFET | 5V P-channel MOSFET in N-Well | Width (`w`), Length (`l`), fingers, dummy gates, well taps |
| `diode_n` | `diode_n` | Diode | N+/P-Sub substrate diode / floating protection | Area, perimeter, cathode/anode contact configurations |
| `diode_p` | `diode_p` | Diode | P+/N-Well diode | Area, perimeter, cathode/anode contact configurations |
| `res_poly` | `res_p` | Resistor | Polysilicon resistor (`RS`, ~95 Ω/sq) | Resistor width (`w`), length (`l`), contact sizing |
| `res_diff` | `res_d` | Resistor | N-Well diffusion resistor (`RR`, ~834 Ω/sq) | Resistor width (`w`), length (`l`), octagonal corner trims |
| `moscap` | `cap` | Capacitor | CSIO MOS gate-oxide capacitor | Plate dimensions (`x`, `y`), capacitance estimation |

### Interconnect & Contacts

| PCell Name | Python Class | Connects | Description |
| :--- | :--- | :--- | :--- |
| `cont_g` | `cont_po` | `GC` (Poly) ↔ `M1` (Metal1) | DRC-compliant gate contact array with minimum poly enclosure |
| `cont_n` | `cont_n` | `AN` (N-Diff) ↔ `M1` (Metal1) | N-diffusion contact array with diffusion surround rules |
| `cont_p` | `cont_p` | `AP` (P-Diff) ↔ `M1` (Metal1) | P-diffusion contact array with diffusion surround rules |
| `via_1` | `via_1` | `M1` (Metal1) ↔ `M2` (Metal2) | Standard inter-metal via array with M1 and M2 overhangs |

---

## Standard GDSII Libraries

When KLayout starts, `tech/pymacros/TR-1um_libraries.lym` automatically registers the pre-built GDS libraries into the KLayout Library Browser:

1. **`TR-1um_stdcell` (`TR-1um_STDCELL.gds`):**  
   11-track (11T) standard cell library including basic gates (`INV`, `NAND2/3/4`, `NOR2/3/4`, `AND2/3/4`, `OR2/3/4`, `XOR2`, `XNOR2`), complex cells (`AOI`, `OAI`, `MUX2`), sequential circuits (`DFF`, `RSLATCH`), buffer trees (`CLKBUF`, `BUFTH` Schmitt trigger), and physical cells (`TAP`, `FILL`).
2. **`TR-1um_esd` (`TR-1um_ESD.gds`):**  
   High-voltage/ESD-hardened clamp MOSFETs (`MNE`, `MPE`), ESD diodes, and 5V I/O protection structures.
3. **`TR-1um_frame` (`TR-1um_frame_25x25.gds`):**  
   Complete 2.5 mm × 2.5 mm shuttle chip frame with bonding pad ring, dedicated power/ground supply rails, alignment marks, and seal rings.
4. **`TR-1um_characters` / `TR-1um_characters2` (`TR-1um_Characters*.gds`):**  
   Standardized alphanumeric fonts and alignment targets for chip revision labeling and mask identification.

---

## Physical Verification Workflows

The package provides automated command-line execution for DRC, LVS, SVS, and Mask Data Preparation.

### Design Rule Check (DRC)

- **Drawing Layer DRC:** Checks design rules on custom Drawing Layer layouts:
  ```bash
  klayout -b -r tech/drc/run.drc -rd input=<path_to_layout.gds> [-rd top_cell=<top_cell>]
  ```
- **IP62 Mask Layer DRC:** Sign-off rule deck verifying physical foundry mask layers:
  ```bash
  klayout -b -r tech/drc/run_IP62.drc -rd input=<path_to_mask_layout.gds> [-rd top_cell=<top_cell>]
  ```
- **Mask Data Preparation (MDP Export):** Synthesizes IP62 mask layers directly from Drawing Layer geometry:
  ```bash
  klayout -b -r tech/drc/run_mdp.drc -rd input=drawing.gds -rd output=mask.gds [-rd cellname=<top_cell>]
  # Or using the Python CLI utility:
  python3 tech/drc/MDP_TR-1um_to_IP62.py tech/drc/run_mdp.drc drawing.gds mask.gds --top <top_cell>
  ```
- **Tiled Multi-Threaded DRC:** Splits large-area layouts into 1 mm tiles across 8 parallel threads:
  ```bash
  klayout -b -r tech/drc/run_tile.drc -rd input=<path_to_layout.gds> -rd output=report.lyrdb
  ```

*For comprehensive rule descriptions and parameter options, see [tech/drc/README.md](tech/drc/README.md).*

### Layout Versus Schematic (LVS) & SVS

- **Drawing Layer LVS:** Extracts devices and compares against a schematic SPICE netlist:
  ```bash
  klayout -b -r tech/lvs/run.lvs -rd input=<layout.gds> -rd schematic=<circuit.spice> [-rd top_cell=<top_cell>]
  ```
- **IP62 Mask Layer LVS:** Verifies physical mask layouts against a schematic netlist:
  ```bash
  klayout -b -r tech/lvs/IP62/run.lvs -rd input=<mask_layout.gds> -rd schematic=<circuit.spice>
  ```
- **Netlist-Only Extraction:** Extracts hierarchical SPICE netlists including `AS`/`AD`/`PS`/`PD` without running comparison:
  ```bash
  klayout -b -r tech/lvs/run.lvs -rd input=<layout.gds> -rd extract_only=true
  ```
- **Schematic-vs-Schematic (SVS):** Direct netlist-to-netlist comparison between two SPICE netlists:
  ```bash
  klayout -b -r tech/lvs/run_svs.lvs -rd extracted=<extracted.spice> -rd schematic=<circuit.spice>
  ```

*For device extraction parameters, combiner rules, and tolerances, see [tech/lvs/README.md](tech/lvs/README.md).*

### Batch Automation & Exit Status

All top-level DRC and LVS decks feature standard exit codes and automatic report generation for integration into headless scripts and CI/CD pipelines:

| Tool / Deck | Exit Status `0` | Exit Status `1` | Default Report Output |
| :--- | :--- | :--- | :--- |
| `run.drc` | Clean (0 violations) | Violations detected or load error | `<input_basename>.lyrdb` |
| `run_IP62.drc` | Clean (0 violations) | Violations detected or load error | `<input_basename>.lyrdb` |
| `run.lvs` | Netlists match | Netlist mismatch or syntax error | `<cell_name>.lvsdb` |
| `IP62/run.lvs` | Netlists match | Netlist mismatch or syntax error | `<cell_name>.lvsdb` |
| `run_svs.lvs` | Netlists match | Netlist mismatch or syntax error | `<circuit_basename>.svsdb` |

---

## Related Documentation

- **[DRC User Guide & Rule Reference](tech/drc/README.md):** Detailed guide to Drawing vs. IP62 mask layers, rule categories Cat-1 to Cat-10, electrical checks, and MDP conversion.
- **[LVS User Guide & Extraction Reference](tech/lvs/README.md):** Detailed guide to extracted device models, pin swappability, parallel device combiners, and tolerance specifications.
- **[OpenSUSI TR-1um Project Root](../../README.md):** Overview of the open-source PDK ecosystem, models, standard cells, and design guides.

---

## License

This package is licensed under the Apache License, Version 2.0. See the repository root [LICENSE](../../LICENSE) for full details.
