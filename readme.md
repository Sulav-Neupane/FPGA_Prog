# AUP-ZU3 FPGA Clocking & LED Projects

Three AMD/Xilinx **Vivado 2025.1** projects targeting the **RealDigital AUP-ZU3** (Zynq UltraScale+ XCZU3EG MPSoC). Each project demonstrates a different clock source and frequency-scaling method to blink **LED0 (`AF5`)** at **1 Hz** (0.5 s ON, 0.5 s OFF).

## Environment

- **Board:** RealDigital AUP-ZU3 (Zynq UltraScale+ XCZU3EG)
- **Toolchain:** AMD Vivado v2025.1 (lin64)
- **OS:** Ubuntu 24.04.5 LTS (VirtualBox)

## Project Overview

| Project | Clock Source | Clock Path / Scaling | Divider Counter | Output Frequency | Timing (WNS / WHS) | Bitstream |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **`01_PS_CLK`** | Zynq PS `pl_clk0` | 100.000 MHz single-ended | 26-bit (`0` to `49_999_999`) | 1 Hz (0.5 s toggle) | `+8.443 ns` / `+0.054 ns` | `design_1_wrapper.bit` |
| **`02_DIFF_CLK`** | Differential PL Clock | 100.000 MHz → `IBUFDS` + `BUFG` | 26-bit (`0` to `49_999_999`) | 1 Hz (0.5 s toggle) | `+8.495 ns` / `+0.058 ns` | `diff_clk_top.bit` |
| **`03_PLL_CLK`** | Differential PL Clock | 100.000 MHz → `PLLE4_ADV` (**×8 / 4 = 200.000 MHz**) | 27-bit (`0` to `99_999_999`) | 1 Hz (0.5 s toggle) | `+3.650 ns` / `+0.035 ns` | `pll_design_wrapper.bit` |

All three designs pass timing with **0 failing endpoints**.

---

## Project Details

### 1. `01_PS_CLK` — Zynq Processing System Clock (100 MHz → 1 Hz)

Uses the Zynq UltraScale+ MPSoC IP (`zynq_ultra_ps_e_0`) in a Vivado Block Design (`design_1`).

- **Clock & Reset:** `pl_clk0` (`clk_pl_0`) drives `led_counter_0` and `proc_sys_reset_0` at **100.000 MHz** (10.000 ns period), with `pl_resetn0` feeding the reset block.
- **Logic:** `led_counter.v` increments a 26-bit counter and toggles `led_0` every `50,000,000` cycles (`0.5 s`).
- **Key Files:**
  - `01_PS_CLK/01_PS_CLK.xpr`
  - `01_PS_CLK/01_PS_CLK.srcs/sources_1/new/led_counter.v`
  - `01_PS_CLK/01_PS_CLK.srcs/sources_1/bd/design_1/design_1.bd`
  - `01_PS_CLK/01_PS_CLK.srcs/constrs_1/new/led_constraints.xdc`

### 2. `02_DIFF_CLK` — Differential PL Clock with Buffer (100 MHz → 1 Hz)

Pure-RTL design using the AUP-ZU3's onboard 100 MHz differential clock without the Processing System.

- **Clock Buffer:** `diff_clk_buffer.v` instantiates `IBUFDS` (differential-to-single-ended conversion) followed by `BUFG` (global clock distribution).
- **Reset Synchronizer:** `diff_clk_top.v` passes active-low switch `resetn` through a 2-stage `ASYNC_REG` flip-flop synchronizer.
- **Logic:** `led_counter.v` counts `0` to `49_999_999` (`50,000,000` cycles) and toggles `led` every `0.5 s`.
- **Key Files:**
  - `02_DIFF_CLK/02_DIFF_CLK.xpr`
  - `02_DIFF_CLK/02_DIFF_CLK.srcs/sources_1/new/diff_clk_top.v`
  - `02_DIFF_CLK/02_DIFF_CLK.srcs/sources_1/new/diff_clk_buffer.v`
  - `02_DIFF_CLK/02_DIFF_CLK.srcs/sources_1/imports/new/led_counter.v`
  - `02_DIFF_CLK/02_DIFF_CLK.srcs/constrs_1/new/diff_clk_constraints.xdc`

### 3. `03_PLL_CLK` — PLL Multiplier & Clock Divider (100 MHz → 200 MHz → 1 Hz)

Vivado Block Design (`pll_design`) using the Clocking Wizard (`PLLE4_ADV`) to double the onboard 100 MHz differential clock to **200 MHz**, then divide it down to **1 Hz**.

- **PLL Configuration (`clk_wiz_0`):**
  - `CLKIN_PERIOD = 10.000 ns` (**100.000 MHz**)
  - `DIVCLK_DIVIDE = 1`
  - `CLKFBOUT_MULT = 8` → VCO = `800 MHz`
  - `CLKOUT0_DIVIDE = 4` → `clk_out1` = **`200.000 MHz`** (5.000 ns period)
- **Reset:** `proc_sys_reset_0` gates `resetn` using `clk_wiz_0`'s `locked` output (`dcm_locked`) and external `resetn_0`.
- **Logic:** `led_counter_200.v` counts `0` to `99_999_999` (`100,000,000` cycles at 200 MHz = `0.5 s`) and toggles `led_0`.
- **Key Files:**
  - `03_PLL_CLK/03_PLL_CLK.xpr`
  - `03_PLL_CLK/03_PLL_CLK.srcs/sources_1/new/led_counter_200.v`
  - `03_PLL_CLK/03_PLL_CLK.srcs/sources_1/bd/pll_design/pll_design.bd`
  - `03_PLL_CLK/03_PLL_CLK.srcs/constrs_1/new/pll_constraints.xdc`

---

## Pin Assignments (`.xdc`)

| Signal | Package Pin | I/O Standard | Used In |
| :--- | :--- | :--- | :--- |
| Differential Clock P (`clk_p` / `CLK_IN1_D_0_clk_p`) | `D7` | `LVDS` | `02_DIFF_CLK`, `03_PLL_CLK` |
| Differential Clock N (`clk_n` / `CLK_IN1_D_0_clk_n`) | `D6` | `LVDS` | `02_DIFF_CLK`, `03_PLL_CLK` |
| Reset Switch SW0 (`resetn` / `resetn_0`) | `AB1` | `LVCMOS12` | `02_DIFF_CLK`, `03_PLL_CLK` |
| User LED0 (`led` / `led_0`) | `AF5` | `LVCMOS12` | All projects |

---

## Clock Divider Math

To produce a **1 Hz** LED blink (50% duty cycle: `0.5 s` ON, `0.5 s` OFF), the output register toggles every half-period:

$$\text{Toggle Count} = \frac{f_{\text{clk}}}{2 \times f_{\text{out}}} - 1$$

- **At 100 MHz** (`01_PS_CLK`, `02_DIFF_CLK`): `100,000,000 / 2 - 1 = 49,999,999` (fits in **26 bits**)
- **At 200 MHz** (`03_PLL_CLK`): `200,000,000 / 2 - 1 = 99,999,999` (fits in **27 bits**)

---

## How to Run on the AUP-ZU3

1. Open the desired `.xpr` project in **Vivado 2025.1**.
2. Power the AUP-ZU3 via `EXT PWR` and connect the USB2 (JTAG/UART) port to your host machine (with USB passthrough enabled if running Ubuntu in VirtualBox).
3. In Vivado, open **Hardware Manager → Open Target → Auto Connect → Program Device**.
4. Program the FPGA using the corresponding bitstream:
   - `01_PS_CLK/01_PS_CLK.runs/impl_1/design_1_wrapper.bit`
   - `02_DIFF_CLK/02_DIFF_CLK.runs/impl_1/diff_clk_top.bit`
   - `03_PLL_CLK/03_PLL_CLK.runs/impl_1/pll_design_wrapper.bit`
5. **For `02_DIFF_CLK` and `03_PLL_CLK`:** Set slide switch **SW0 (`AB1`)** to **HIGH (`1`)** to release the active-low reset so LED0 starts blinking.
