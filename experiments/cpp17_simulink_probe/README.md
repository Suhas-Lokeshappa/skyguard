# SG-FEAS-001 — C++17 / Simulink integration probe

**Status:** Draft; pending execution on a licensed MATLAB/Simulink R2026b host.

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
