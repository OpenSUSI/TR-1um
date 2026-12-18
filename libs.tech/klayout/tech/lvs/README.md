# TR-1um KLayout LVS
==================

Explains how to use the TR-1um LVS (Layout Versus Schematic) and SVS (Schematic Versus Schematic) rule decks for the OpenSUSI TR-1um 1µm CMOS technology.

# Table of contents
- [TR-1um KLayout LVS](#tr-1um-klayout-lvs)
- [Table of contents](#table-of-contents)
  - [Overview: Drawing LVS vs. Mask LVS](#overview-drawing-lvs-vs-mask-lvs)
  - [Folder Structure](#folder-structure)
  - [Prerequisites](#prerequisites)
  - [Installation & Setup](#installation--setup)
  - [Usage](#usage)
    - [CLI](#cli)
      - [1. Standard Drawing Layer LVS (`run.lvs`)](#1-standard-drawing-layer-lvs-runlvs)
      - [2. Mask Layer LVS (`IP62/run.lvs`)](#2-mask-layer-lvs-ip62runlvs)
      - [3. Netlist-Only Extraction Mode](#3-netlist-only-extraction-mode)
      - [4. Netlist-vs-Netlist Comparison / SVS (`run_svs.lvs`)](#4-netlist-vs-netlist-comparison--svs-run_svslvs)
      - [LVS Outputs & Visualization](#lvs-outputs--visualization)
    - [GUI](#gui)
  - [Supported Devices & Extracted Parameters](#supported-devices--extracted-parameters)
  - [Device Combination & Simplification](#device-combination--simplification)
  - [Custom SPICE Reader & Writer](#custom-spice-reader--writer)
  - [Standard Cell Equivalent Pins](#standard-cell-equivalent-pins)
  - [License](#license)

---

## Overview: Drawing LVS vs. Mask LVS

The TR-1um physical verification ecosystem supports both the simplified full-custom flow and the foundry mask sign-off flow:

1. **Drawing Layer LVS (`run.lvs` / `lvs.lylvs`)**:  
   Performs hierarchical device extraction directly on Drawing Layer layouts (`AP`, `AN`, `AR`, `AC`, `GC`, `GR`, `WN`, `CO`, `M1`, `V1`, `M2`, `PO`). It directly includes the layer definitions and electrical connectivity definitions from `drc/00_Layers.drc` and `drc/02_Device.drc`, guaranteeing 100% synchronization between DRC and LVS checks.
2. **Mask Layer LVS (`IP62/run.lvs`)**:  
   Performs extraction and comparison on layouts represented in physical Tokai Rika IP62 process mask layers (`PSUB`, `NW`, `HVNW`, `L`, `NF`, `PF`, `CL`, `SG`, `PM`, `NM`, `R`, `PSD`, `NSD`, `CONT`, `M1`, `TC`, `M2`, `PRO`).
3. **Schematic-vs-Schematic / SVS (`run_svs.lvs`)**:  
   Enables netlist-to-netlist comparison between two SPICE netlists (e.g. pre-extracted layout netlist vs. schematic netlist, or two design iterations) without re-extracting geometry.

---

## Folder Structure

```text
📁 lvs
 ┣ 📁 IP62                         LVS rule deck for Tokai Rika IP62 mask layers
 ┃  ┣ 📜 00_DerivedLayers.lvs      Physical mask layer connectivity and device derivations
 ┃  ┣ 📜 03_Extract.lvs            Device extraction for IP62 mask layers
 ┃  ┗ 📜 run.lvs                   Top-level LVS runset for IP62 mask layouts
 ┣ 📜 01_Combiner.lvs              Custom device combiners (MOS, Resistors, Caps, Diodes)
 ┣ 📜 02_Device.lvs                Custom device class definitions with L/W/m parameters
 ┣ 📜 03_Extract.lvs               Device extraction and connectivity for Drawing layers
 ┣ 📜 04_Custom.lvs                Custom SPICE reader/writer delegates (MyReader, MyWriter)
 ┣ 📜 05_Compare.lvs               Netlist comparison, port validation, and stdcell pins
 ┣ 📜 flatten_generated_pins.rb    Pre-alignment pin flattener for auto-generated names
 ┣ 📜 lvs.lylvs                    KLayout macro definition for LVS GUI (Tools menu)
 ┣ 📜 run.lvs                      Top-level LVS runset for Drawing layer layouts
 ┣ 📜 run_svs.lvs                  Schematic-vs-Schematic (SVS) comparison rule deck
 ┗ 📜 README.md                    Documentation for TR-1um LVS
```

---

## Prerequisites

You need the following tools installed to run TR-1um LVS:

- **KLayout**: version `0.30.5` or later (recommended: `0.30.13`+; verified with `0.30.14`).
- **Ruby**: embedded within KLayout (standard in KLayout binary installations).
- **Bash**: standard Linux shell environment.
- **Python 3.8+** (optional): for utility netlist processing and test automation.

---

## Installation & Setup

To enable the TR-1um technology and LVS menus in KLayout, set the `KLAYOUT_PATH` environment variable:

```bash
export PDK_ROOT=/path/to/OpenSUSI
export PDK=TR-1um
export KLAYOUT_PATH=$PDK_ROOT/$PDK/libs.tech/klayout:$PDK_ROOT/$PDK/libs.tech/klayout/tech
```

Alternatively, create a symbolic link directly into your user's `.klayout` directory:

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

You can run TR-1um LVS via batch-mode [CLI](#cli) or interactively using the KLayout [GUI](#gui).

### CLI

KLayout executes LVS scripts in batch mode using `-b` (batch) and `-r` (run script). Configuration parameters are passed using `-rd <key>=<value>`.

#### 1. Standard Drawing Layer LVS (`run.lvs`)

Compares an input GDSII layout against a schematic SPICE netlist:

```bash
klayout -b -r run.lvs \
  -rd input=<path_to_layout.gds> \
  -rd schematic=<path_to_schematic.spice> \
  [-rd top_cell=<top_cell_name>] \
  [-rd report=<path_to_output.lvsdb>] \
  [-rd extracted=<path_to_output.extracted>] \
  [-rd run_mode=deep|flat] \
  [-rd spice_format=simulation|lvs] \
  [-rd no_combine=true] \
  [-rd ignore_top_ports_mismatch=true] \
  [-rd strict_stdcel_pins=true]
```

**Options & Parameters:**

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `input` | Path | *(Required)* | Path to the input GDSII / OASIS layout file. |
| `circuit` / `schematic` | Path | `simulation/<cell>.spice` | Path to the schematic SPICE netlist file. |
| `top_cell` | String | Auto-detected | Top-level cell name to extract and compare. |
| `report` | Path | GUI window / `<cell>.lvsdb` | Path to the output LVS report database (`.lvsdb`). |
| `extracted` | Path | `<cell>.extracted` | Path to save the extracted layout SPICE netlist. |
| `run_mode` | `deep` \| `flat` | `deep` | Hierarchical (`deep`) or flat (`flat`) extraction. |
| `spice_format` | `simulation` \| `lvs`| `simulation` | SPICE model naming convention (`simulation` matches Xschem/ngspice models: `PMOS`, `NMOS`, `MPE`, `MNE`). |
| `no_combine` | Boolean | `false` | When set to `true`, disables automatic device merging/combining. |
| `ignore_top_ports_mismatch` | Boolean | `false` | When `false` (default), strict port matching is enforced via `flag_missing_ports`. When `true`, missing top-level ports are ignored. |
| `strict_stdcel_pins` | Boolean | `false` | When `true`, disables commutative equivalent pin declarations on standard logic gates. |

**Example:**

```bash
klayout -b -r run.lvs \
  -rd input=my_design.gds \
  -rd schematic=my_design.spice \
  -rd top_cell=my_top_cell \
  -rd report=my_design.lvsdb
```

#### 2. Mask Layer LVS (`IP62/run.lvs`)

To run LVS on physical mask layouts adhering to the Tokai Rika IP62 mask format:

```bash
klayout -b -r IP62/run.lvs \
  -rd input=<path_to_mask_layout.gds> \
  -rd schematic=<path_to_schematic.spice> \
  -rd top_cell=<top_cell_name> \
  -rd report=<path_to_output.lvsdb>
```

**Example:**

```bash
klayout -b -r IP62/run.lvs \
  -rd input=my_design_mask.gds \
  -rd schematic=my_design.spice \
  -rd top_cell=my_top_cell \
  -rd report=my_design_mask.lvsdb
```

#### 3. Netlist-Only Extraction Mode

To extract the SPICE netlist from layout without performing schematic comparison, set `-rd netlist_only=true`:

```bash
klayout -b -r run.lvs \
  -rd input=<path_to_layout.gds> \
  -rd top_cell=<top_cell_name> \
  -rd netlist_only=true \
  -rd extracted=<output_netlist.cir>
```

**Example:**

```bash
klayout -b -r run.lvs \
  -rd input=my_design.gds \
  -rd top_cell=my_top_cell \
  -rd netlist_only=true \
  -rd extracted=my_design_extracted.cir
```

#### 4. Netlist-vs-Netlist Comparison / SVS (`run_svs.lvs`)

Compares two SPICE netlists directly without layout extraction:

```bash
klayout -b -r run_svs.lvs \
  -rd input=<dummy_or_source_layout.gds> \
  -rd target_netlist=<path_to_extracted.cir> \
  -rd schematic=<path_to_schematic.spice> \
  -rd report=<output_comparison.lvsdb> \
  [-rd combine_devices=true] \
  [-rd no_simplify=true] \
  [-rd no_series_res=true] \
  [-rd no_parallel_res=true] \
  [-rd ignore_top_ports_mismatch=true]
```

**Example:**

```bash
klayout -b -r run_svs.lvs \
  -rd input=my_design.gds \
  -rd target_netlist=my_design_extracted.cir \
  -rd schematic=my_design.spice \
  -rd report=my_design_svs.lvsdb
```

#### LVS Outputs & Visualization

A successful or failing LVS run generates:
1. **Extracted SPICE Netlist** (`<cell>_extracted.cir` or `<cell>.extracted`): complete netlist with extracted device dimensions and parasitic substrate/well connections.
2. **LVS Report Database** (`<cell>.lvsdb`): XML-formatted cross-reference database mapping layout nets, circuits, and devices to schematic equivalents.

You can inspect the results using the command-line:

```bash
klayout <layout.gds> -mn <report.lvsdb>
```

Or within the KLayout GUI:
1. Open KLayout: `klayout <layout.gds>`
2. Select **Tools -> Netlist Browser** from the menu bar.
3. Open the `.lvsdb` file to review matched and unmatched circuits, net discrepancies, and pin differences.

---

### GUI

When `KLAYOUT_PATH` is loaded, TR-1um registers the LVS action under KLayout's **Tools** menu:

- **Tools -> LVS -> TR-1um LVS(Drawing)** (`lvs.lylvs`):  
  Executes `run.lvs` against the active cell in the layout window.
  
Upon completion:
- A log window displays extraction and comparison statistics.
- The **Netlist Browser** opens automatically, highlighting any unmatched nets or missing device instances directly on the layout canvas.

---

## Supported Devices & Extracted Parameters

The TR-1um LVS extractor identifies 9 primitive device types across both 5V core CMOS and I/O domains:

| Device Category | Class | Model (`simulation`) | Model (`lvs`) | Extracted Parameters | Terminals |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **5V PMOS Transistor** | `XMOS4Transistor` | `PMOS` | `PMOS` | `W`, `L`, `m` | `D`, `G`, `S`, `B` (`WN`) |
| **5V NMOS Transistor** | `XMOS4Transistor` | `NMOS` | `NMOS` | `W`, `L`, `m` | `D`, `G`, `S`, `B` (`BULK`) |
| **5V ESD PMOS Transistor** | `XMOS4Transistor` | `MPE` | `PMOS` | `W`, `L`, `m` | `D`, `G`, `S`, `B` (`WN`) |
| **5V ESD NMOS Transistor** | `XMOS4Transistor` | `MNE` | `NMOSE` | `W`, `L`, `m` | `D`, `G`, `S`, `B` (`BULK`) |
| **P-Diffusion Diode** | `MDiode` | `DP` | `DP` | `A`, `P`, `m`, `Area`, `Pj` | `A` (Anode), `C` (Cathode/`WN`) |
| **N-Diffusion Diode** | `MDiode` | `DN` | `DN` | `A`, `P`, `m`, `Area`, `Pj` | `A` (Anode), `C` (Cathode/`BULK`) |
| **Polysilicon Resistor** | `LWResistor` | `F_RS` | `F_RS` | `W`, `L`, `m` | `tA`, `tB` |
| **Diffusion Resistor with Bulk** | `LWResistorWithBulk`| `F_RR` | `F_RR` | `W`, `L`, `m` | `tA`, `tB`, `tW` (Bulk/`WR`) |
| **CSIO Capacitor with Bulk** | `LWCapacitorWithBulk`| `F_CSIO` | `F_CSIO` | `A`, `P`, `W`, `L`, `m` | `tA` (`GC`), `tB` (`AC`), `tW` (`WC`) |

> **Parameter Tolerances**:
> - MOSFET Gate Width (`W`): 1% relative tolerance
> - MOSFET Gate Length (`L`): 0% relative tolerance (exact grid match required)

---

## Device Combination & Simplification

The LVS deck includes custom combiners defined in `01_Combiner.lvs` that merge split device geometries in parallel or series:

- **Parallel MOSFETs (`XMOS4DeviceCombiner`)**:  
  Transistors connected in parallel with matching `W` and `L` merge into a single instance with combined multiplier `m`.
- **Series & Parallel Resistors (`RESDeviceCombiner`)**:  
  - **Series**: Resistors sharing a node and equal width `W` merge by summing lengths (`L_total = L1 + L2`).
  - **Parallel**: Resistors with identical dimensions combine into an effective multiplier `m`.
- **Parallel Capacitors (`CAPDeviceCombiner`)**:  
  Capacitors in parallel (including 3-terminal bulk connections) merge by summing areas and perimeters.
- **Parallel Diodes (`DiodeDeviceCombiner`)**:  
  Parallel diodes merge by summing junction area `A` and perimeter `P`.

To disable device combining during debugging, specify `-rd no_combine=true`.

---

## Custom SPICE Reader & Writer

In `04_Custom.lvs`, TR-1um defines specialized reader and writer delegates:

- **`MyReader` (`RBA::NetlistSpiceReaderDelegate`)**:  
  Translates standard SPICE subcircuit invocations (`X...`) for devices such as `PMOS`, `NMOS`, `F_RS`, `F_RR`, `F_CSIO`, `DP`, and `DN` into KLayout primitive device instances. This allows netlists generated by Xschem or standard PDK symbol libraries to match layout extraction without manual syntax conversion.
- **`MyWriter` (`RBA::NetlistSpiceWriterDelegate`)**:  
  Controls parameter formatting when exporting extracted SPICE netlists, ensuring valid syntax for ngspice simulations.
- **Pin Flattener (`flatten_generated_pins.rb`)**:  
  Pre-inspects the hierarchy and flattens non-top subcircuits that contain auto-generated pin names (`$1`, `$2`), preventing spurious port mismatches during hierarchical alignment.

---

## Standard Cell Equivalent Pins

In digital design, symmetric logic gates have logically interchangeable input pins. By default, `05_Compare.lvs` registers pin permutation rules for the TR-1um standard cell library:

- `AND2_X1`, `NAND2`: Inputs `A`, `B` are interchangeable.
- `AND3_X1`, `NAND3`: Inputs `A`, `B`, `C` are interchangeable.
- `AND4_X1`, `NAND4`: Inputs `A`, `B`, `C`, `D` are interchangeable.
- `OR2`, `NOR2`, `XOR2`, `XNOR2`: Inputs `A`, `B` are interchangeable.
- `OR3`, `NOR3`, `OR4`, `NOR4`: Symmetrical inputs are interchangeable.

To disable pin swapping and enforce strict schematic-to-layout pin identity, use:

```bash
-rd strict_stdcel_pins=true
```

---

## License

This LVS rule set is licensed under the **Apache License, Version 2.0**.  
See the [`LICENSE`](../../../../../LICENSE) file for details.
