# TR-1um KLayout DRC
==================

Explains how to use the TR-1um DRC (Design Rule Check) rule decks for the OpenSUSI TR-1um 1µm CMOS technology.

# Table of contents
- [TR-1um KLayout DRC](#tr-1um-klayout-drc)
- [Table of contents](#table-of-contents)
  - [Overview: Drawing vs. Mask Layers](#overview-drawing-vs-mask-layers)
  - [Folder Structure](#folder-structure)
  - [Prerequisites](#prerequisites)
  - [Installation & Setup](#installation--setup)
  - [Usage](#usage)
    - [CLI](#cli)
      - [1. Drawing Layer DRC (Standard Flow)](#1-drawing-layer-drc-standard-flow)
      - [2. Mask Layer DRC (IP62 Sign-Off Flow)](#2-mask-layer-drc-ip62-sign-off-flow)
      - [3. Mask Data Preparation (MDP Export)](#3-mask-data-preparation-mdp-export)
      - [4. Tiled Multi-Threaded DRC](#4-tiled-multi-threaded-drc)
      - [DRC Outputs, Exit Codes & Visualization](#drc-outputs-exit-codes--visualization)
    - [GUI](#gui)
  - [Rule Decks & Categories](#rule-decks--categories)
    - [Drawing Layer Rule Categories (Cat-1 to Cat-9)](#drawing-layer-rule-categories-cat-1-to-cat-9)
    - [IP62 Mask Layer Rule Sets](#ip62-mask-layer-rule-sets)
    - [Tape-Out Matching Rules](#tape-out-matching-rules)
  - [Layer Mapping Reference](#layer-mapping-reference)
  - [License](#license)

---

## Overview: Drawing vs. Mask Layers

The TR-1um PDK provides two complementary verification flows:

1. **Drawing Layer Flow (`run.drc` / `drc.lydrc`)**:  
   Designed for simplified chip design and full-custom layouts (such as standard cells). Designers work with a streamlined set of intuitive drawing layers (`AP`, `AN`, `AR`, `AC`, `GC`, `GR`, `WN`, `CO`, `M1`, `V1`, `M2`, `PO`). Implant masks and device recognition layers are generated automatically during post-processing.
2. **Mask Layer / IP62 Flow (`run_IP62.drc` / `drc_IP62.lydrc`)**:  
   Targeted for foundry sign-off verification using the physical photolithography mask layers (`PSUB`, `NW`, `HVNW`, `L`, `NF`, `PF`, `CL`, `PBE`, `NBE`, `SG`, `PM`, `NM`, `R`, `PSD`, `NSD`, `CONT`, `M1`, `TC`, `M2`, `PRO`).
3. **Mask Data Preparation (`run_mdp.drc`)**:  
   Bridges the two flows by synthesizing the complete set of IP62 manufacturing mask layers directly from a Drawing Layer GDS layout.

---

## Folder Structure

```text
📁 drc
 ┣ 📁 IP62                         Contains rule decks for Tokai Rika IP62 mask layers
 ┃  ┣ 📜 00_Layers.drc             IP62 mask layer inputs and definitions
 ┃  ┣ 📜 01_Basics.drc             Off-grid and unsupported layer checks
 ┃  ┣ 📜 02_Device.drc             Device recognition and well layer combinations
 ┃  ┣ 📜 03_Check.drc              Well and implant displacement checks
 ┃  ┣ 📜 04_Check.drc              Active area displacement checks
 ┃  ┣ 📜 05_Check.drc              Contact layer rules
 ┃  ┣ 📜 06_Check.drc              Salicide gate rules & source/drain definitions
 ┃  ┣ 📜 07_Check.drc              Channel width & endcap checks
 ┃  ┣ 📜 08_Check.drc              Interconnect & via rules (M1, TC, M2)
 ┃  ┣ 📜 09_Check.drc              IO & pad rules (PRO)
 ┃  ┗ 📜 10_TapeOut.drc            Foundry tape-out policy audit error rules
 ┣ 📜 00_Layers.drc                Drawing layer inputs and derived base layers
 ┣ 📜 01_Basics.drc                Off-grid, twisted polygon, and non-diagonal checks
 ┣ 📜 02_Device.drc                Derived device layers (MOSFET, diode, resistor, pad)
 ┣ 📜 03_Electrical.drc            Substrate tie-down, ESD, and floating-gate checks
 ┣ 📜 04_TapeOut.drc               Tape-out matching rules
 ┣ 📜 MDP_TR-1um_to_IP62.py        Python CLI utility for automated MDP export
 ┣ 📜 drc.lydrc                    KLayout macro definition for Drawing DRC (Tools menu)
 ┣ 📜 drc_IP62.lydrc               KLayout macro definition for IP62 Mask DRC (Tools menu)
 ┣ 📜 run.drc                      Top-level DRC deck for Drawing layers
 ┣ 📜 run_IP62.drc                 Top-level DRC deck for IP62 Mask layers
 ┣ 📜 run_mdp.drc                  Mask Data Preparation (Drawing -> Mask GDS export)
 ┣ 📜 run_tile.drc                 Tiled multi-threaded DRC execution deck
 ┗ 📜 README.md                    Documentation for TR-1um DRC
```

---

## Prerequisites

You need the following tools installed to run TR-1um DRC:

- **KLayout**: version `0.30.5` or later (recommended: `0.30.13`+; verified with `0.30.14`).
- **Ruby**: embedded within KLayout (standard in KLayout binary installations).
- **Bash**: standard Linux shell environment.
- **Python 3.8+** (optional): for utility scripts such as RDB parsing and design rule generation.

---

## Installation & Setup

To make the TR-1um technology and DRC menus available inside KLayout, configure the `KLAYOUT_PATH` environment variable:

```bash
export PDK_ROOT=/path/to/OpenSUSI
export PDK=TR-1um
export KLAYOUT_PATH=$PDK_ROOT/$PDK/libs.tech/klayout:$PDK_ROOT/$PDK/libs.tech/klayout/tech
```

Alternatively, you can create a symbolic link directly into your user's `.klayout` directory:

```bash
mkdir -p ~/.klayout/salt
ln -s /path/to/TR-1um/libs.tech/klayout ~/.klayout/salt/TR-1um
```

Launch KLayout in edit mode to verify the setup:

```bash
klayout -e
```

---

## Usage

You can execute the TR-1um DRC either via the command-line interface ([CLI](#cli)) in batch mode or through the KLayout graphical user interface ([GUI](#gui)).

### CLI

KLayout executes DRC decks in batch mode using the `-b` (batch) and `-r` (run script) flags. Configuration parameters are passed at runtime using `-rd <key>=<value>`.

Both `run.drc` and `run_IP62.drc` feature automated batch verification and standard exit codes, making them ideal for CI/CD pipelines and headless scripts:
- **Exit Code `0`**: DRC clean (0 violations detected).
- **Exit Code `1`**: DRC failed (violations detected, e.g. `DRC FAILED: X violations detected in <report>.lyrdb`), or layout loading error (e.g., layout contains multiple top cells without `-rd top_cell` specified).
- **Default Report Generation**: In batch mode, if `-rd report=<file>` is omitted, the report automatically defaults to `<input_basename>.lyrdb` (e.g., `my_design.gds` generates `my_design.lyrdb`).

#### 1. Drawing Layer DRC (Standard Flow)

The main Drawing Layer DRC deck is `run.drc`. It checks geometric and electrical design rules on the simplified designer layers.

```bash
klayout -b -r run.drc \
  -rd input=<path_to_layout.gds> \
  [-rd top_cell=<top_cell_name>] \
  [-rd report=<output_report.lyrdb>] \
  [-rd skip_warnings=true]
```

**Parameters (`run.drc`):**

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `input` | Path | *(Required)* | Path to the input GDSII / OASIS layout file. |
| `top_cell` | String | Auto-detected | Name of the top-level cell to verify. Auto-detected if layout has a single top cell; if multiple top cells exist, specify `-rd top_cell=<cell_name>`. |
| `report` | Path | `<input_basename>.lyrdb` | Path to the output KLayout DRC report database (`.lyrdb`). In batch mode, defaults to `<input_basename>.lyrdb` (or `drc.lyrdb` if input is unnamed). In GUI mode, defaults to an in-memory database. |
| `skip_warnings` | Boolean | `false` | When set to `true`, disables warning-level checks (e.g., ESD PMOS/NMOS tie-down warnings). |

**Examples:**

```bash
# Minimal invocation (automatically generates my_design.lyrdb and exits with 0 or 1):
klayout -b -r run.drc -rd input=my_design.gds

# Full invocation with explicit top cell, custom report path, and warnings disabled:
klayout -b -r run.drc \
  -rd input=my_design.gds \
  -rd top_cell=my_top_cell \
  -rd report=my_design_drc.lyrdb \
  -rd skip_warnings=true
```

#### 2. Mask Layer DRC (IP62 Sign-Off Flow)

To verify physical mask layouts adhering to the Tokai Rika IP62 mask format, execute `run_IP62.drc`:

```bash
klayout -b -r run_IP62.drc \
  -rd input=<path_to_mask_layout.gds> \
  [-rd top_cell=<top_cell_name>] \
  [-rd report=<output_report.lyrdb>]
```

**Parameters (`run_IP62.drc`):**

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `input` | Path | *(Required)* | Path to the input mask-level GDSII / OASIS file. |
| `top_cell` | String | Auto-detected | Name of the top-level cell to verify. If multiple top cells exist, specify `-rd top_cell=<cell_name>`. |
| `report` | Path | `<input_basename>.lyrdb` | Path to the output KLayout DRC report database (`.lyrdb`). In batch mode, defaults to `<input_basename>.lyrdb`. |

**Examples:**

```bash
# Minimal invocation (automatically generates my_design_mask.lyrdb):
klayout -b -r run_IP62.drc -rd input=my_design_mask.gds

# Explicit top cell and report file:
klayout -b -r run_IP62.drc \
  -rd input=my_design_mask.gds \
  -rd top_cell=my_top_cell \
  -rd report=my_design_mask_drc.lyrdb
```

#### 3. Mask Data Preparation (MDP Export)

The `run_mdp.drc` script converts a Drawing Layer GDS into a complete IP62 Mask Layer GDS:

```bash
klayout -b -r run_mdp.drc \
  -rd input=<path_to_drawing_layout.gds> \
  -rd output=<path_to_output_mask.gds> \
  [-rd cellname=<top_cell_name>]
```

**Parameters (`run_mdp.drc`):**

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `input` | Path | *(Required)* | Path to the input Drawing Layer GDSII layout. |
| `output` | Path | *(Required)* | Path for the generated IP62 Mask Layer GDSII layout. |
| `cellname` | String | Auto-detected | Top cell name to convert. |

**Example:**

```bash
klayout -b -r run_mdp.drc \
  -rd input=my_design_drawing.gds \
  -rd output=my_design_mask.gds \
  -rd cellname=my_top_cell
```

##### Command Utility: `MDP_TR-1um_to_IP62.py`

Alternatively, you can use the command-line utility `MDP_TR-1um_to_IP62.py` (located in the current DRC directory) to automate the MDP export process:

```bash
# Syntax:
# python3 MDP_TR-1um_to_IP62.py <RFILE> <INPUT_GDS> <OUTPUT_GDS> --top <TOPCELL>

python3 MDP_TR-1um_to_IP62.py \
  run_mdp.drc \
  my_design_drawing.gds \
  my_design_mask.gds \
  --top my_top_cell
```

This Python script runs KLayout in batch mode (`klayout -b -r ...`), automatically setting the required `cellname`, `input`, and `output` parameters, and validates the command execution.

Once generated, the resulting mask layout can be verified against the foundry sign-off rules using the IP62 Mask Layer DRC deck (`run_IP62.drc`).

#### 4. Tiled Multi-Threaded DRC

For large full-chip layouts, `run_tile.drc` partitions the verification into 1 mm tiles using 8 parallel CPU threads:

```bash
klayout -b -r run_tile.drc \
  -rd input=<path_to_layout.gds> \
  -rd output=<output_report.lyrdb>
```

**Example:**

```bash
klayout -b -r run_tile.drc \
  -rd input=full_chip.gds \
  -rd output=full_chip_drc.lyrdb
```

#### DRC Outputs, Exit Codes & Visualization

##### Exit Status in Batch Mode
When running in batch mode (`-b`), both `run.drc` and `run_IP62.drc` report the execution outcome directly through process return codes and standard streams:
- **Success (`exit 0`)**: Layout is clean with 0 violations. Outputs `DRC PASSED: Clean (0 violations). Report written to <report>.lyrdb`.
- **Violations Detected (`exit 1`)**: Rule violations were found. Outputs `DRC FAILED: <count> violations detected in <report>.lyrdb` to `stderr`.
- **Error (`exit 1`)**: Uninitialized report database or layout loading issue (such as ambiguous multiple top cells).

##### Inspecting Violation Markers
The DRC process generates a standard KLayout Layout Report Database file (`.lyrdb`). You can inspect and navigate errors in KLayout using:

```bash
klayout <path_to_layout.gds> -m <path_to_report.lyrdb>
```

Or open the layout in KLayout GUI and launch the **Marker Browser**:
1. Open KLayout GUI: `klayout <path_to_layout.gds>`
2. Select **Tools -> Marker Browser** from the menu.
3. Open or browse to the generated `.lyrdb` file.
4. Click on any error category in the list to highlight the corresponding violation shapes on the layout canvas.

---

### GUI

When `KLAYOUT_PATH` is configured, TR-1um adds interactive DRC menu entries under **Tools -> DRC**:

1. **Tools -> DRC -> TR-1um DRC(Drawing)** (`drc.lydrc`):  
   Executes the Drawing layer DRC deck against the active view in KLayout.
2. **Tools -> DRC -> TR-1um DRC(MASK)** (`drc_IP62.lydrc`):  
   Executes the IP62 Mask layer DRC deck against the active view.

Once executed, the DRC progress dialog will appear, and the **Marker Browser** will open automatically upon completion, displaying all flagged violations.

---

## Rule Decks & Categories

### Drawing Layer Rule Categories (Cat-1 to Cat-9)

The Drawing Layer DRC deck (`run.drc`) covers 9 categories of geometric and connectivity rules:

| Category | Identifier | Description | Key Checks |
| :--- | :--- | :--- | :--- |
| **Cat-1** | `Prohibited` | Invalid layer intersections and isolated shapes | `AP` over `WN(R)` / `WN(C)`, `CO` outside active/gate, `CO`/`V1`/`PO` outside metal. |
| **Cat-2** | `WN-AC/AR` | Well and passive device dimensions | `WN` min width (8.0µm), space (4.0µm), notch (7.0µm); `AC` capacitor width & spacing; `AR` resistor enclosures. |
| **Cat-3** | `AP/AN/DP/DN` | Active diffusion and transistor channels | `AP`/`AN` min width (1.4µm), spacing (1.4µm); PMOS/NMOS channel W (3.4µm–60µm), L (1.0µm–30µm); diode spacing. |
| **Cat-4** | `GC/CO` | Polysilicon gate and contact rules | `GC` gate width (1.0µm), spacing (1.0µm), endcap (1.2µm, 2.4µm concave); `CO` fixed size (1.0µm x 1.0µm), spacing (1.0µm). |
| **Cat-5** | `AC/AR/GR` | Resistors and capacitor enclosures | Poly resistor `RS` (W: 4.0–20µm, L: 20–100µm); Diffusion resistor `RR` (W: 2.8–20µm, L: 13–100µm); octagonal corner trimming. |
| **Cat-6** | `BEOL` | Back-End-Of-Line interconnect rules | `M1` width (1.8µm), space (1.4µm / 2.0µm wide); `V1` fixed (1.2µm x 1.2µm); `M2` width (2.4µm), space (2.0µm); enclosure rules. |
| **Cat-7** | `ESD` | IO and ESD protection device rules | ESD PMOS/NMOS channel dimensions (W: 11–60µm, L: 2–30µm); large ESD contact `COE` (3.0µm x 3.0µm); drain spacing (7.0µm). |
| **Cat-8** | `PAD` | Wire bonding and probe pad rules | `PO` pad opening width (10.0µm), space (20.0µm); `PP` bonding pad (70.0µm); metal enclosures (5.0µm); lead-out rules. |
| **Cat-9** | `Electrical` | Connectivity and antenna rules | Floating gate check (`GC.ANT`), substrate and well tie-down connections, ESD source backgate ties. |

### IP62 Mask Layer Rule Sets

The IP62 deck (`run_IP62.drc`) evaluates rules on individual process mask levels divided across modular files in the `IP62/` subdirectory:

- **`01_Basics.drc`**: Grid snapping (0.050µm on-grid) and rejection of unsupported legacy layers (`RHP`, `HPBE`, `HNBE`).
- **`02_Device.drc`**: Device recognition booleans and well classification (`NWCS`, `NWMP`, `NWRR`, `PWMN`).
- **`03_Check.drc`**: Well spacing (`NWMP`, `NWRR`, `NWCS`) and field implant (`NF`, `PF`) alignment to `PSUB`.
- **`04_Check.drc`**: Active area (`L`) enclosures and distances to `PSUB`.
- **`05_Check.drc`**: Contact (`CONT`) crossing and boundary checks against `L`, `SG`, and `M1`.
- **`06_Check.drc`**: Salicide gate (`SG`) rules, source/drain definitions (`SDMP`, `SDMN`), and gate-to-contact spacing.
- **`07_Check.drc`**: Channel width (`Wmin >= 3.4µm`) and gate endcap enclosures.
- **`08_Check.drc`**: Metal interconnects (`M1`, `M2`) and through-hole via (`TC`) rules.
- **`09_Check.drc`**: Pad opening (`PRO`) clearances and metal overlaps.
- **`10_TapeOut.drc`**: Tape-out audit matching rules.

### Tape-Out Matching Rules

Both `04_TapeOut.drc` and `IP62/10_TapeOut.drc` verify foundry sign-off audit constraints matching Tokai Rika's tape-out policy:

- `ER0045`: M1 minimum spacing (1.4µm).
- `ER0047`: M2 minimum spacing (2.0µm).
- `ER1402`: M1 wide-metal spacing (2.0µm for wire width >= 10µm).
- `ER1811`: Pad M1 to Via1 (`TC`) minimum enclosure (15.0µm).
- `ER1812`: Pad M2 to Via1 (`TC`) minimum enclosure (15.0µm).
- `ERMP08` / `ERMN09`: MOSFET contact spacing constraints (1.0µm).
- `ERMP11` / `ERMN12`: Gate to contact spacing constraints (1.0µm).
- `ERCSIO06` / `ERCSIO13`: CSIO capacitor metal and salicide spacing/enclosure.

---

## Layer Mapping Reference

The following table summarizes the Drawing Layers used in design layouts versus the Mask Layers generated by MDP for manufacturing:

| Drawing Layer | GDS Layer/Datatype | Description | Mask Layer Equivalent | GDS Layer/Datatype |
| :--- | :--- | :--- | :--- | :--- |
| `WN` | `140/0` | N-well / P-well marker | `PSUB`, `NW`, `HVNW` | `140/0`, `36/0`, `141/0` |
| `AP` | `3/1` | Active P+ (PMOS / Diode P) | `L`, `PSD`, `PM` | `3/0`, `9/0`, `35/0` |
| `AN` | `3/2` | Active N+ (NMOS / Diode N) | `L`, `NSD`, `NM` | `3/0`, `28/0`, `7/0` |
| `AR` | `3/3` | Active Resistor (Diffusion R) | `L`, `R` | `3/0`, `12/0` |
| `AC` | `3/4` | Active Capacitor (CSIO) | `L`, `CL` | `3/0`, `143/0` |
| `GC` | `8/1` | Gate Polysilicon | `SG` | `8/0` |
| `GR` | `8/2` | Resistor Polysilicon | `SG`, `R` | `8/0`, `12/0` |
| `CO` | `11/0` | Contact | `CONT` | `11/0` |
| `M1` | `13/0` | Metal-1 | `M1` | `13/0` |
| `V1` | `19/0` | Via-1 | `TC` | `19/0` |
| `M2` | `20/0` | Metal-2 | `M2` | `20/0` |
| `PO` | `14/0` | Pad Opening | `PRO` | `14/0` |
| `M1_LBL` | `48/0` | Metal-1 Text Label | `M1_LBL` | `48/0` |
| `M2_LBL` | `49/0` | Metal-2 Text Label | `M2_LBL` | `49/0` |
| `M1PIN` | `48/1` | Metal-1 Pin | `M1PIN` | `48/1` |
| `M2PIN` | `49/1` | Metal-2 Pin | `M2PIN` | `49/1` |
| `MASK` | `63/0` | DRC Waiver Area | — | — |
| `PTECT` | `63/1` | Protection Area Marker | `MEAS` | `63/1` |
| `ESD` | `63/2` | IO/ESD Area Recognition | `ESD` | `63/2` |
| `TEMP` / `SCRB` | `80/0` | Scribe Line / Seal Ring | `SCRB` | `80/0` |

---

## License

This DRC rule set is licensed under the **Apache License, Version 2.0**.  
See the [`LICENSE`](../../../../../LICENSE) file for details.
