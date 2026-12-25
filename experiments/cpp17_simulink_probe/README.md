# SG-FEAS-001 — C++17 / Simulink integration probe

**Status:** PASS on project owner's licensed host; pending team review.

## Purpose

Prove that Simulink can execute a handwritten, compiled ISO C++17 S-function on the host. This is a feasibility experiment, not the drone controller or a formal Embedded Coder generated-code SIL test.

## Prerequisites

- Ubuntu 26.04 LTS (observed project host)
- MATLAB and Simulink R2026b Update 4 (observed project installation)
- GCC/G++ 14.3.0 (observed compiler); MATLAB must see this compiler.
- If using the project's user-local compiler links, run in MATLAB:

```matlab
setenv('PATH', [getenv('HOME') '/.local/skyguard-toolchain/bin:' getenv('PATH')]);
mex -setup cpp
```

## Run

From the repository root in MATLAB:

```matlab
cd('experiments/cpp17_simulink_probe')
run_cpp17_probe
```

The function builds the MEX into a temporary directory, creates an unsaved model in memory, simulates it in normal mode, and asserts the output. Close the probe model without saving after inspection. No generated binaries are committed.

## Acceptance

- MEX build succeeds with the explicit C++17 dialect; the compile-time assertion requires ISO C++17.
- Simulink executes the compiled S-function.
- Every logged output equals 42 for the input of 14 and gain of 3.
- Console prints `SG-FEAS-001 PASS` only after the assertion succeeds.

Report the result and any errors in issue #2. Do not include license identifiers or secret values. A successful result does not establish real-time or flight-safety properties and does not settle the professor's final SIL interface requirement.

## Execution record — 2026-12-25

| Field | Observed result |
| --- | --- |
| Test | SG-FEAS-001 |
| Host | Native Ubuntu 26.04.1 LTS, x86-64 |
| MATLAB | R2026b Update 4 (26.2.0) |
| Simulink | R2026b (26.2) |
| Compiler | GCC/G++ 14.3.0, configured by MEX |
| Language standard | C++17, enforced by compile-time assertion |
| Input | 14 |
| Expected output | 42 |
| Observed samples | 42, 42, 42 |
| Result | PASS |

Evidence: project owner's MATLAB Command Window screenshot, following execution of the probe on the project host. The model screenshot separately shows the three connected blocks. The console reported:

```text
MEX completed successfully.
SG-FEAS-001 PASS: compiled ISO C++17 S-function executed.
Expected: 42; actual samples: [42 42 42]
```

This is a user-executed feasibility result, not a CI run. The local Git SHA was not captured in the screenshot; the test was run following the instructions for the probe branch. A team reviewer should reproduce the run before merging. License and absolute personal paths are deliberately omitted.
