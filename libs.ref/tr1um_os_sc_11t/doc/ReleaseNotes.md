# Release Notes — TR-1µm Standard Cell Library

## Tech Info

| Attribute | Value |
| :--- | :--- |
| **Technology** | TR-1um |
| **Version** | 2.2701.0 |
| **Date** | 08 Dec 2026 |

---

Released the standard cell library for the **Tokai Rika 1 µm CMOS technology**.

## ✋ Caution

**The input pin order for the Basic Logic Gates is aligned with the IHP-sg13g2 and Skywater-sky130 PDKs: from VDD to VSS direction: `{A, B, C, ...}`**

👉 [Reference Issues#145](https://github.com/OpenSUSI/TR-1um/issues/145)

## 1. Changes for Release

- **Version 2.2701.0:** Newly release the 11-track standard cell library `tr1um_os_sc_11t`

## 2. Cell List

| Category | Included Cells (36 cells) |
| :--- | :--- |
| **Sequential Circuits (FF / Latch)** | `MUXDFFRB`, `DFFRB`, `DFFS`, `DFF`, `EDFFRB`, `RSLATCH` |
| **Buffers / Inverters / Delay** | `BUFTH` (Schmitt-trigger input), `BUF_X1`, `BUF_X2`, `INV_X1`, `INV_X2`, `DEL1` |
| **Basic Logic Gates** | `NAND2`, `NAND3`, `NAND4`, `NOR2`, `NOR3`, `NOR4`, `AND2_X1`, `AND3_X1`, `AND4_X1`, `OR2`, `OR3`, `OR4` |
| **Complex Gates / MUX / EXOR** | `AOI21`, `AOI22`, `OAI21`, `OAI22`, `MUX2`, `XOR2`, `XNOR2` |
| **Physical Cells (Tap / Filler)** | `TAP2`, `TAP3`, `FILL1` (Spacer), `FILL2` (MOS Decap), `FILL3` (MOS Decap) |
