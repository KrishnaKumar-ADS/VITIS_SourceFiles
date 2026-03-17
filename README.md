# Lab 2 – Improving Performance of the Xilinx HLS Design Flow

> **Reference:** [Xilinx UPF HLS Lab 2 – Improving Performance](https://xilinx.github.io/xup_high_level_synthesis_design_flow/Lab2.html)  
> **Tool:** Vitis HLS 2022.2  
> **Target FPGA:** `xc7z020clg400-1` (PYNQ-Z2 Board)

---

## Table of Contents

1. [Overview](#1-overview)
2. [Objectives](#2-objectives)
3. [Algorithm – What the Design Does](#3-algorithm--what-the-design-does)
4. [Project Structure](#4-project-structure)
5. [Lab Flow – Step by Step](#5-lab-flow--step-by-step)
6. [Understanding the Optimization Problem](#6-understanding-the-optimization-problem)
7. [HLS Directives Explained](#7-hls-directives-explained)
   - [TRIPCOUNT](#71-tripcount-directive)
   - [INLINE](#72-inline-directive)
   - [PIPELINE](#73-pipeline-directive)
   - [DATAFLOW](#74-dataflow-directive)
   - [DATAFLOW + FIFO Configuration](#75-dataflow--fifo-configuration)
8. [Solution Comparison & Results](#8-solution-comparison--results)
9. [Final Hardware Architecture](#9-final-hardware-architecture)
10. [Key Concepts Summary](#10-key-concepts-summary)
11. [Exam-Ready Quick Reference](#11-exam-ready-quick-reference)
12. [Future Projects](#12-future-projects)
    - [Sobel Edge Detection](#121-edge-detection-using-the-sobel-filter)
    - [Histogram Equalization](#122-histogram-equalization-for-contrast-enhancement)
    - [Gaussian Blur](#123-gaussian-blur-2d-convolution-kernel)

---

## 1. Overview

This lab demonstrates how to take a working C/C++ image-processing program and use **Vitis HLS directives (pragmas)** to generate efficient FPGA hardware that is **faster**, **parallel**, and **pipelined**.

The central idea is:

```
Software Code (Sequential) ──► HLS Compiler + Directives ──► FPGA Hardware (Parallel)
```

Without any directives, the HLS tool generates slow, purely sequential hardware. With directives, it produces deeply pipelined, task-parallel hardware capable of processing **one pixel per clock cycle**.

---

## 2. Objectives

After completing this lab, you will be able to:

- ✅ Add directives (pragmas) to an HLS design
- ✅ Understand the effect of the **INLINE** directive
- ✅ Improve throughput using the **PIPELINE** directive
- ✅ Enable task-level parallelism using **DATAFLOW**
- ✅ Reduce BRAM usage by replacing ping-pong buffers with **FIFOs**
- ✅ Read and interpret HLS synthesis reports (latency, II, resource usage)

---

## 3. Algorithm – What the Design Does

The design performs **image filtering** through a three-stage color-space pipeline:

```
┌─────────────────────────────────────────────────────┐
│                    DESIGN PIPELINE                  │
│                                                     │
│   ┌──────────┐    ┌──────────┐    ┌──────────────┐  │
│   │          │    │          │    │              │  │
│   │ rgb2yuv  │───►│ yuv_scale│───►│  yuv2rgb     │  │
│   │          │    │          │    │              │  │
│   └──────────┘    └──────────┘    └──────────────┘  │
│   RGB → Y'UV      Filter/Scale    Y'UV → RGB        │
│                                                     │
│   INPUT: RGB Image         OUTPUT: Filtered RGB     │
└─────────────────────────────────────────────────────┘
```

### The Three Core Functions

| Function     | Description                                                       |
|--------------|-------------------------------------------------------------------|
| `rgb2yuv`    | Converts each RGB pixel to Y'UV color space (luminance + chrominance) |
| `yuv_scale`  | Applies scaling factors to Y, U, V components (the actual filter) |
| `yuv2rgb`    | Converts the filtered Y'UV pixel back to RGB                       |

Each function iterates over the **entire image** pixel-by-pixel using nested loops (rows × columns).

> **Note:** The original code uses `malloc()` for large image buffers. Since `malloc()` is not synthesisable by HLS, a conditional workaround using the `SYNTHESIS` macro is used. Vitis HLS automatically defines `SYNTHESIS` during synthesis, switching to the HLS-compatible code path.

---

## 4. Project Structure

```
lab2/
├── yuv_filter.c          ← Main algorithm (top-level HLS function)
├── yuv_filter_test.c     ← Self-checking testbench
├── image_aux.c           ← Image helper utilities
├── image_aux.h           ← Image type definitions (max dimensions, typedefs)
├── Makefile              ← Compile & run for software validation
└── pynq_yuv_filter.tcl   ← TCL script to auto-create the HLS project
```

---

## 5. Lab Flow – Step by Step

```
 STEP 1            STEP 2               STEP 3             STEP 4
   │                  │                    │                  │
   ▼                  ▼                    ▼                  ▼
Validate C       Create HLS           Open Project       Apply Directives
Program          Project via TCL      in GUI             & Synthesize
(make)           (vitis_hls -f        (vitis_hls -p      (Solutions 1–5)
                  pynq_yuv_filter.tcl) yuv_filter.prj)
```

### Step 1 – Validate the C Design

Run the software testbench to confirm algorithmic correctness **before** touching HLS.

```bash
cd {labs}/lab2
make
```

Expected output:
```
Test passed
```

This compiles `yuv_filter.c`, `yuv_filter_test.c`, and `image_aux.c` using `gcc`, runs the executable, and verifies outputs.

---

### Step 2 – Create the HLS Project (TCL Script)

Instead of a manual GUI setup, a TCL script automates project creation:

```bash
vitis_hls -f pynq_yuv_filter.tcl
```

The script performs the following automatically:

```
TCL Script Actions
──────────────────────────────────────────────
1. Create project directory: yuv_filter.prj
2. Add source files:         yuv_filter.c, image_aux.c
3. Add testbench:            yuv_filter_test.c
4. Set solution name:        solution1
5. Set target device:        xc7z020clg400-1
6. Set clock period:         (as specified)
7. Run C Synthesis
8. Generate RTL (Verilog + VHDL)
──────────────────────────────────────────────
```

---

### Step 3 – Open the Project in GUI

```bash
vitis_hls -p yuv_filter.prj
```

You will see the following layout in the Vitis HLS Explorer:

```
Explorer
├── Source
│   └── yuv_filter.c
├── Testbench
│   └── yuv_filter_test.c
└── Solutions
    └── solution1  ← synthesis results, reports
```

---

### Step 4 – Apply Directives (Multiple Solutions)

The lab progresses through **5 Solutions**, each adding more optimization:

```
Solution 1 → Baseline + TRIPCOUNT only         (latency = ?)
Solution 2 → PIPELINE off (no auto-pipeline)   (slow, sequential)
Solution 3 → PIPELINE on inner loops           (improved throughput)
Solution 4 → PIPELINE + DATAFLOW               (task parallelism, ping-pong BRAMs)
Solution 5 → PIPELINE + DATAFLOW + FIFO        (best: low latency, low BRAM)
```

---

## 6. Understanding the Optimization Problem

### Why the Original Code Is Slow on FPGA

The three functions execute **sequentially** — `rgb2yuv` must completely finish before `yuv_scale` begins:

```
TIME ──────────────────────────────────────────────────────►

│◄──── rgb2yuv ────►│◄──── yuv_scale ────►│◄──── yuv2rgb ────►│

 Sequential: no overlap, hardware sits idle while waiting
```

Each inner loop body also executes one iteration at a time:

```
Loop Without Pipeline:

Cycle  1: pixel[0][0] → compute
Cycle  7: pixel[0][1] → compute    (6 cycles per pixel — wasted!)
Cycle 13: pixel[0][2] → compute
...
```

### What We Want

```
Pipelined Loop (one pixel per clock cycle):

Cycle 1: pixel[0][0] → Stage 1
Cycle 2: pixel[0][1] → Stage 1 │ pixel[0][0] → Stage 2
Cycle 3: pixel[0][2] → Stage 1 │ pixel[0][1] → Stage 2 │ pixel[0][0] → Stage 3
...
                    Throughput: 1 pixel / clock cycle ✅
```

---

## 7. HLS Directives Explained

### 7.1 TRIPCOUNT Directive

**Problem:** Loop bounds in this design are runtime variables (image width/height), so HLS reports `?` for latency — it cannot determine how many iterations a loop runs.

**Solution:** `TRIPCOUNT` tells HLS the *expected* min/max/average iteration counts for **reporting purposes only** (does not affect synthesis logic).

```c
// Uncomment these pragmas in yuv_filter.c (lines 76, 79, 116, 119, 156, 159)
#pragma HLS TRIPCOUNT min=1 max=1920 avg=1280
```

```
Before TRIPCOUNT:            After TRIPCOUNT:
─────────────────            ────────────────
Latency: ?                   Latency: 7,372,833 cycles
II:      ?                   II:      Calculable
```

> ⚠️ TRIPCOUNT only affects analysis reports. It does **not** constrain synthesis.

---

### 7.2 INLINE Directive

**What it does:** Removes the function-call boundary, embedding the sub-function's logic directly into the calling function.

```
Without INLINE:                     With INLINE:
───────────────                     ────────────
                                    
yuv_filter()                        yuv_filter()
  │                                   ├─ [rgb2yuv logic embedded]
  ├─► rgb2yuv()   ← call overhead     ├─ [yuv_scale logic embedded]
  ├─► yuv_scale() ← call overhead     └─ [yuv2rgb logic embedded]
  └─► yuv2rgb()   ← call overhead
                                    No call overhead.
                                    Better cross-function optimization.
```

**Benefits:**
- Eliminates function-call control logic from hardware
- Allows the HLS tool to optimise across function boundaries
- Enables the application of DATAFLOW at the parent level

---

### 7.3 PIPELINE Directive

This is the **most impactful** single optimization for loop throughput.

**Apply to:** The **innermost loop** of each function (`RGB2YUV_LOOP_Y`, `YUV_SCALE_LOOP_Y`, `YUV2RGB_LOOP_Y`).

```c
// Applied inside yuv_filter.c inner loops:
#pragma HLS PIPELINE
```

**How pipelining works:**

```
WITHOUT PIPELINE (Solution 2):
────────────────────────────────────────────────────────
Cycle:  1    2    3    4    5    6    7    8    9   10
       [px0                        ][px1                ]
        ↑ 6 cycles per pixel. Sequential, no overlap.

WITH PIPELINE (Solution 3):
────────────────────────────────────────────────────────
Cycle:  1    2    3    4    5    6    7    8    9   10
       [px0 S1][px0 S2][px0 S3][px0 S4][px0 S5][px0 S6]
             [px1 S1][px1 S2][px1 S3][px1 S4][px1 S5][px1 S6]
                    [px2 S1][px2 S2]...
        ↑ II=1: one new pixel starts every clock cycle ✅
```

**Key metric — Initiation Interval (II):**

| II Value | Meaning                                  |
|----------|------------------------------------------|
| II = 1   | ✅ Ideal: one new input every clock cycle |
| II = 2   | One new input every 2 cycles             |
| II = N   | One new input every N cycles             |

**Effect:** Loop latency formula changes from:
```
Without Pipeline:  Latency = body_latency × iteration_count
With Pipeline:     Latency = body_latency + iteration_count  ← much smaller!
```

**Resource trade-off:** More FFs, LUTs, and DSPs are used to build the pipeline stages, but BRAM stays the same.

---

### 7.4 DATAFLOW Directive

**Problem after PIPELINE:** Even though each function's inner loop is pipelined, the functions themselves still run **sequentially**:

```
WITHOUT DATAFLOW (Solution 3):
────────────────────────────────────────────────────────────────────
  rgb2yuv  ████████████████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░
  yuv_scale░░░░░░░░░░░░░░░░░░░░████████████████████░░░░░░░░░░░░░░░
  yuv2rgb  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░████████████████

  ░ = idle    █ = active     → functions cannot overlap
```

**Apply DATAFLOW** to the top-level `yuv_filter` function:

```c
#pragma HLS DATAFLOW   // applied to yuv_filter() top-level function
```

```
WITH DATAFLOW (Solution 4):
────────────────────────────────────────────────────────────────────
  rgb2yuv  ████████████████████████████████████████░░░░░░░░
  yuv_scale░░░░░░░████████████████████████████████████░░░░░
  yuv2rgb  ░░░░░░░░░░░████████████████████████████████████

  → Functions overlap! Pixels stream from one stage to the next.
  → Dataflow Throughput ≈ 1920×1280 = 2,457,600 cycles (1 pixel/clock) ✅
```

**How DATAFLOW connects functions:**

```
┌──────────┐   buffer   ┌──────────┐   buffer   ┌──────────┐
│          │───────────►│          │───────────►│          │
│ rgb2yuv  │            │ yuv_scale│            │ yuv2rgb  │
│          │◄───────────│          │◄───────────│          │
└──────────┘ (ping-pong └──────────┘ (ping-pong └──────────┘
              BRAM buf)               BRAM buf)

  Default buffer type = Ping-Pong BRAM → doubles BRAM usage ⚠️
```

**Trade-off:** BRAM usage **doubles** because Vitis HLS inserts full-sized ping-pong buffers between each stage to allow producer and consumer to run concurrently.

---

### 7.5 DATAFLOW + FIFO Configuration

**Problem with Solution 4:** Ping-pong buffers are large (sized to hold the full image) and waste BRAM.

**Solution:** Since data access is **purely sequential** (streaming), we can replace ping-pong buffers with tiny FIFOs.

```
Solution Settings → config_dataflow:
  default_channel = fifo
  fifo_depth      = 2
```

```
WITHOUT FIFO config (Solution 4):         WITH FIFO config (Solution 5):
──────────────────────────────────        ──────────────────────────────
┌─────────┐ [████████████] ┌──────┐      ┌─────────┐ [▪▪] ┌──────────┐
│ rgb2yuv │ Ping-Pong BRAM │scale │  →   │ rgb2yuv │ FIFO │ yuv_scale│
└─────────┘ (full image sz) └──────┘      └─────────┘  d=2  └──────────┘

  BRAM: 2× original              BRAM: minimal (depth=2 FIFOs)
  Latency: higher                Latency: lower ✅ (no need to
                                           wait for full image buffer)
```

**Why this works:** Because `rgb2yuv` writes pixels in strict order and `yuv_scale` reads them in the same strict order, a 2-element FIFO is sufficient to decouple the stages — no random access needed.

---

## 8. Solution Comparison & Results

### Performance Progression

| Solution | Directives Applied                     | Latency (cycles)  | II   | Key Observation                         |
|----------|----------------------------------------|-------------------|------|-----------------------------------------|
| 1        | TRIPCOUNT only                         | ~7,372,833        | —    | Baseline; HLS auto-pipelines some loops |
| 2        | PIPELINE off (all loops)               | Much higher       | —    | Pure sequential; worst performance      |
| 3        | PIPELINE (inner loops only)            | Reduced           | ~1   | Pipelined loops; functions still serial |
| 4        | PIPELINE + DATAFLOW                    | Similar latency   | ~1   | Task-parallel; BRAM doubles             |
| 5        | PIPELINE + DATAFLOW + FIFO (depth=2)  | **Lowest** ✅      | ~1   | Best: low latency & low BRAM            |

### Resource Usage Trend

```
Resource      Sol2 (baseline)   Sol3 (pipeline)   Sol4 (dataflow)   Sol5 (FIFO)
─────────────────────────────────────────────────────────────────────────────────
LUTs          Low               ↑ Increased       Similar           Similar
Flip-Flops    Low               ↑ Increased       Similar           Similar
DSP48E        8                 ↑ Increased       Similar           Similar
BRAM          12,288            Same              ↑↑ Doubled        ↓ Reduced ✅
```

### Baseline Synthesis Numbers (Solution 1 – with TRIPCOUNT)

| Metric               | yuv_filter (top) | rgb2yuv     | yuv2rgb     |
|----------------------|------------------|-------------|-------------|
| Clock Period         | 6.960 ns         | 6.960 ns    | 6.960 ns    |
| Worst-Case Latency   | 7,372,833        | 2,457,608   | 2,457,610   |
| DSP48E               | 8                | 3           | 4           |
| BRAM                 | 12,288           | —           | —           |
| Flip-Flops           | 932              | 358         | 255         |
| LUTs                 | 1,728            | 592         | 423         |

---

## 9. Final Hardware Architecture

After applying all optimisations (Solution 5), the hardware looks like this:

```
                    OPTIMIZED FPGA HARDWARE ARCHITECTURE
                    ─────────────────────────────────────

  RGB Input
     │
     ▼
┌──────────────────────────────────────────────────────────────┐
│                     yuv_filter (DATAFLOW)                    │
│                                                              │
│  ┌─────────────┐   FIFO   ┌─────────────┐   FIFO   ┌──────────────┐ │
│  │             │  (d=2)   │             │  (d=2)   │              │ │
│  │   rgb2yuv   │─────────►│  yuv_scale  │─────────►│   yuv2rgb    │ │
│  │  (PIPELINE) │          │  (PIPELINE) │          │  (PIPELINE)  │ │
│  │             │◄─────────│             │◄─────────│              │ │
│  └─────────────┘          └─────────────┘          └──────────────┘ │
│                                                              │
│  ◄───── All 3 modules active simultaneously (DATAFLOW) ─────►│
│  ◄───── Each module processes 1 pixel/clock   (PIPELINE) ───►│
│  ◄───── Tiny FIFOs between stages             (FIFO cfg) ───►│
└──────────────────────────────────────────────────────────────┘
     │
     ▼
  RGB Output

Throughput: 1 pixel / clock cycle
Theoretical maximum for 1920×1280 image: 2,457,600 cycles
```

---

## 10. Key Concepts Summary

### Sequential vs. Pipelined vs. Dataflow

```
SEQUENTIAL (no directives):
┌──────┐  ┌──────┐  ┌──────┐  ┌──────┐  ┌──────┐  ┌──────┐
│ px 0 │  │ px 1 │  │ px 2 │  │ px 3 │  │ px 4 │  │ px 5 │
└──────┘  └──────┘  └──────┘  └──────┘  └──────┘  └──────┘
▲ Each pixel takes N cycles. No overlap.

PIPELINED LOOP (PIPELINE directive):
Cycle:  1    2    3    4    5    6    7    8
px0:  [ S1 ][ S2 ][ S3 ][ S4 ][ S5 ][ S6 ]
px1:       [ S1 ][ S2 ][ S3 ][ S4 ][ S5 ][ S6 ]
px2:             [ S1 ][ S2 ][ S3 ][ S4 ][ S5 ][ S6 ]
▲ Overlap within one function. II=1 achieved.

DATAFLOW (PIPELINE + DATAFLOW directive):
         rgb2yuv        yuv_scale       yuv2rgb
px0: [──────────────►][─────────────►][────────────]
px1:   [──────────────►][─────────────►][────────────]
px2:     [──────────────►][─────────────►][────────────]
▲ Overlap across functions. Full streaming pipeline.
```

### Directive Decision Tree

```
Is latency reported as "?"
        │
        ▼
       YES → Add TRIPCOUNT (for reporting only)
        │
        ▼
Does each loop body take multiple cycles?
        │
        ▼
       YES → Apply PIPELINE to innermost loops
              │
              ▼
       Are functions still running sequentially?
              │
              ▼
             YES → Apply DATAFLOW to top-level function
                    │
                    ▼
              Is data access purely sequential (streaming)?
                    │
                    ▼
                   YES → Use config_dataflow: FIFO, depth=2
                          → Saves BRAM, reduces latency ✅
```

---

## 11. Exam-Ready Quick Reference

| Concept             | Definition                                                                 |
|---------------------|----------------------------------------------------------------------------|
| **HLS**             | High-Level Synthesis: compiles C/C++ into FPGA hardware (RTL)             |
| **Latency**         | Total clock cycles to fully process one image                              |
| **Initiation Interval (II)** | Cycles between accepting new inputs. II=1 is ideal.           |
| **TRIPCOUNT**        | Tells HLS estimated loop iteration count for reporting (not synthesis)    |
| **PIPELINE**         | Overlaps loop iterations; achieves II=1 per inner loop                   |
| **DATAFLOW**         | Makes functions run in parallel as a streaming pipeline                   |
| **Ping-Pong Buffer** | Default DATAFLOW buffer: two full-image-sized BRAMs per stage             |
| **FIFO**             | Small queue buffer (depth=2 sufficient for sequential access); saves BRAM |
| **SYNTHESIS macro**  | Defined by Vitis HLS; used to conditionally compile synthesizable code    |
| **DSP48E**           | Dedicated FPGA multiplier block; used for arithmetic in filters            |
| **BRAM**             | Block RAM on FPGA; used for image buffers between stages                  |

### The Golden Rule of HLS Optimisation

```
┌─────────────────────────────────────────────────────────────────┐
│                                                                 │
│   Software = Sequential  →  FPGA Hardware = Parallel           │
│                                                                 │
│   PIPELINE   → parallelise across loop iterations              │
│   DATAFLOW   → parallelise across functions/tasks              │
│   FIFO       → efficient streaming buffer (sequential access)  │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 12. Future Projects

Building on the concepts covered in this lab, the following projects are natural next steps to deepen understanding of HLS-based image processing on FPGA.

---

### 12.1 Edge Detection Using the Sobel Filter

**Goal:** Implement a hardware-accelerated Sobel edge detection pipeline on the PYNQ-Z2 board using Vitis HLS.

**Description:**
The Sobel filter computes horizontal (Gx) and vertical (Gy) intensity gradients across an image to detect edges. Like the YUV filter pipeline in this lab, it can be decomposed into streaming stages: gradient computation in X, gradient computation in Y, and magnitude calculation.

```
┌───────────────────────────────────────────────┐
│              SOBEL PIPELINE                   │
│                                               │
│  ┌─────────┐   ┌─────────┐   ┌────────────┐  │
│  │         │   │         │   │            │  │
│  │  sobel_x│──►│  sobel_y│──►│  magnitude │  │
│  │         │   │         │   │            │  │
│  └─────────┘   └─────────┘   └────────────┘  │
│  Gx gradient   Gy gradient   sqrt(Gx²+Gy²)   │
└───────────────────────────────────────────────┘
```

**Key HLS Concepts to Apply:**
- `PIPELINE` on inner pixel loops for II=1
- `DATAFLOW` across the three gradient stages
- `ARRAY_PARTITION` on the 3×3 kernel window to allow parallel access
- `config_dataflow: fifo, depth=2` for BRAM-efficient streaming

**Expected Outcome:** A pipelined edge-detection core capable of processing one pixel per clock cycle, producing a grayscale edge map of a 1920×1280 image.

---

### 12.2 Histogram Equalization for Contrast Enhancement

**Goal:** Implement real-time image contrast enhancement using histogram equalization, accelerated on FPGA with HLS directives.

**Description:**
Histogram equalization redistributes pixel intensity values so that the output image uses the full available dynamic range. The algorithm involves three sequential stages — histogram computation, cumulative distribution function (CDF) calculation, and pixel remapping — making it a natural fit for a DATAFLOW pipeline.

```
┌─────────────────────────────────────────────────────┐
│           HISTOGRAM EQUALIZATION PIPELINE           │
│                                                     │
│  ┌───────────┐   ┌──────────┐   ┌───────────────┐  │
│  │           │   │          │   │               │  │
│  │ histogram │──►│ build_cdf│──►│ remap_pixels  │  │
│  │           │   │          │   │               │  │
│  └───────────┘   └──────────┘   └───────────────┘  │
│  Count pixel     Normalize      Apply LUT to        │
│  frequencies     to 0–255       each pixel          │
└─────────────────────────────────────────────────────┘
```

**Key HLS Concepts to Apply:**
- `PIPELINE` on the pixel remapping loop for II=1
- `ARRAY_PARTITION` on the 256-bin histogram array for parallel read/write
- `DATAFLOW` to overlap histogram construction with CDF computation
- Compare BRAM vs. LUT-based storage for the lookup table

**Expected Outcome:** A contrast-enhanced image output with measurably improved brightness distribution, synthesized into efficient FPGA hardware with low latency.

---

### 12.3 Gaussian Blur (2D Convolution Kernel)

**Goal:** Implement a 2D Gaussian blur filter using a sliding window convolution kernel, optimised with HLS directives for real-time FPGA processing.

**Description:**
Gaussian blur applies a weighted 2D convolution kernel (e.g., 5×5) to each pixel, averaging it with its neighbours to smooth the image. This introduces the challenge of **line buffering** — each output pixel depends on multiple rows of input — making it a more complex memory access pattern than the pixel-independent YUV filter in this lab.

```
┌──────────────────────────────────────────────────┐
│            GAUSSIAN BLUR PIPELINE                │
│                                                  │
│  ┌──────────────┐   ┌──────────┐   ┌──────────┐  │
│  │              │   │          │   │          │  │
│  │  line_buffer │──►│  window  │──►│  convolve│  │
│  │  (row cache) │   │  (5×5)   │   │  (dot    │  │
│  │              │   │          │   │  product)│  │
│  └──────────────┘   └──────────┘   └──────────┘  │
│  Buffer rows        Slide window   Multiply by    │
│  for 2D access      across pixels  Gaussian kernel│
└──────────────────────────────────────────────────┘
```

**Key HLS Concepts to Apply:**
- `PIPELINE` on the convolution loop with II=1
- `ARRAY_PARTITION` on the 5×5 window buffer for full parallel access
- Line buffer implemented as a shift-register (`ARRAY_RESHAPE`) to cache the required image rows
- `DATAFLOW` to overlap line buffering with convolution computation

**Expected Outcome:** A real-time blurred image output with configurable kernel size, demonstrating how 2D spatial filters are mapped to streaming FPGA hardware — and illustrating the added complexity of multi-row memory access compared to pixel-independent filters like the YUV pipeline.