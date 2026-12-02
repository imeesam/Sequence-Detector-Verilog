# 01111110 Verilog Sequence Detector

A synchronous digital design that detects the binary pattern `01111110` on a serial input. The project uses a Moore finite state machine and includes separate Verilog design and testbench files.

![State diagram](docs/images/state-diagram.png)

## Project Structure

```text
SNS/
├── README.md
├── src/
│   ├── sequence_detector.v
│   └── sequence_detector_tb.v
└── docs/
    ├── sequence-detector-report.pdf
    ├── sequence-detector-report.docx
    └── images/
        ├── final-circuit.png
        ├── state-diagram.png
        ├── timing-waveform.png
        ├── report-page-1.png
        └── report-page-2.png
```

## Files

- [`src/sequence_detector.v`](src/sequence_detector.v) - Moore FSM implementation
- [`src/sequence_detector_tb.v`](src/sequence_detector_tb.v) - clocked simulation testbench
- [`docs/sequence-detector-report.pdf`](docs/sequence-detector-report.pdf) - complete project report
- [`docs/sequence-detector-report.docx`](docs/sequence-detector-report.docx) - editable project report

## How It Works

The detector starts in `IDLE` and advances through states that recognize:

```text
0 -> 1 -> 1 -> 1 -> 1 -> 1 -> 0
```

The `z` output becomes `1` when the FSM enters the `DETECTED` state after the final `0` is sampled on a rising clock edge. Otherwise, `z` remains `0`.

### FSM States

| State | Recognized Prefix |
| --- | --- |
| `IDLE` | Waiting for the first `0` |
| `S1` | `0` |
| `S2` | `01` |
| `S3` | `011` |
| `S4` | `0111` |
| `S5` | `01111` |
| `S6` | `011111` |
| `DETECTED` | `01111110` |

## Interface

| Signal | Direction | Description |
| --- | --- | --- |
| `clk` | Input | Synchronizes state transitions |
| `reset` | Input | Active-high asynchronous reset |
| `w` | Input | Serial data input |
| `z` | Output | `1` while the detected state is active |

## Simulation

Using Icarus Verilog:

```powershell
iverilog -o sequence_detector.vvp src/sequence_detector.v src/sequence_detector_tb.v
vvp sequence_detector.vvp
```

The testbench sends `01111110` and prints the input and output values at each clock cycle.

## Circuit and Waveform

<p>
  <img src="docs/images/final-circuit.png" alt="Final logic circuit" width="49%">
  <img src="docs/images/timing-waveform.png" alt="Sequence detector timing waveform" width="49%">
</p>

### Report Preview

<p>
  <img src="docs/images/report-page-1.png" alt="Report page 1" width="49%">
  <img src="docs/images/report-page-2.png" alt="Report page 2" width="49%">
</p>

## Tools

- Verilog HDL
- Icarus Verilog or another Verilog simulator
- GTKWave, optional for viewing simulation waveforms
