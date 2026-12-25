# SkyGuard — Project Charter

**Document ID:** SG-CH-001  
**Version:** 0.1  
**Status:** Draft for team review  
**Date:** 2026-12-25  
**Project:** Model-Based Systems Engineering and Runtime Assurance of an Aerial Physical AI System

## 1. Product vision

Develop a simulated autonomous aerial robotic assistant that responds to bounded human-defined task objectives, observes a controlled indoor environment, makes task-level decisions based on perception, and handles unreliable or unavailable information through independent runtime supervision.

The proposed reference mission is to verify the presence of a permitted everyday object within a designated simulated area and return a task result with observation evidence. The mission definition, operating limits, and acceptance criteria remain subject to stakeholder review and requirements analysis.

This is an industry-oriented educational engineering prototype, not a flight-ready or safety-certified product.

## 2. Purpose and engineering outcomes

- Demonstrate the engineering lifecycle from stakeholder needs and requirements to architecture, implementation, integration, verification, validation, and release.
- Develop practical skills in systems architecture, model-based systems engineering (MBSE), interface definition, trade-off analysis, robotics software integration, and Physical AI.
- Develop a reusable automated verification infrastructure that supports repeatable scenario tests, fault injection, independent evaluation, and traceability.
- Demonstrate a working, independently compiled C++ control algorithm coupled to a MATLAB/Simulink plant in a software-in-the-loop (SIL) environment.

## 3. Confirmed academic constraints

| ID | Constraint | Source / status |
|---|---|---|
| AC-001 | C++ control algorithm is mandatory. | Confirmed by project lead as professor's requirement. |
| AC-002 | SIL in MATLAB/Simulink is mandatory. | Confirmed by project lead as professor's requirement. |
| AC-003 | A completely simulated system is sufficient. | Confirmed by project lead. |
| AC-004 | Three-person team. | Confirmed by project lead. |
| AC-005 | No fixed submission deadline is being used for this planning baseline. | Confirmed by project lead for current planning; review actual course milestone constraints with instructor. |

Confirm with the instructor whether direct linking/calling of a separately compiled C++ library is required and whether a ROS 2 co-simulation configuration is acceptable in addition to the direct SIL baseline. The mandatory SIL baseline must not depend on unproven optional tooling.

## 4. Proposed product scope (not baselined requirements)

### In scope for the initial increment

- One simulated quadrotor operating in a bounded indoor environment.
- Self-developed plant/sensor model in MATLAB/Simulink and C++ control software.
- A single task type with a small number of known object categories.
- Perception-driven task decisions, mission states, and a defined simulated fallback response.
- Independent runtime supervision of relevant data validity and task-level requests.
- ROS 2 integration if feasible and accepted under the course constraints.
- Requirements-based system verification, C++ unit tests, scenario/fault injection, and reproducible reports.

### Explicitly out of scope for the initial increment

- Real-world flight or claims of flight safety/certification.
- Unbounded autonomous operation, person tracking, physical manipulation, multi-drone coordination, full SLAM, or custom large-model training.
- Formal compliance claims with industrial or aviation standards.
- Hardware-accelerated inference and heterogeneous workload-isolation research (possible later extensions, not compulsory semester outcomes).

## 5. Stakeholders and proposed team responsibilities

- Academic instructor: validates course deliverable constraints and evaluates the project.
- Simulated operator: provides representative task needs and expected task feedback; needs are to be elicited/validated with an identified representative.
- Three-person development team: builds and verifies the prototype.

Proposed workstreams (pending joint review):

1. Systems Engineering & Integration Lead (Suhas): project architecture, requirements/interfaces, technical trade-offs, C++ mission/supervision implementation, and verification infrastructure.
2. Modelling & Control: plant, sensors, C++ flight-control algorithms, and direct SIL integration.
3. Autonomy & Perception: perception module, navigation/task interfaces, and integration tests.

Each contributor owns tests and reviews for their components. Technical ownership and workload distribution must be agreed jointly.

## 6. Engineering process

Use an iterative V-model-inspired lifecycle with lightweight baseline reviews, configuration management, traceability, risk management, and test planning throughout. Reuse industry tools and libraries where justified rather than implementing everything from scratch.

Planned review gates:
1. Concept / project initiation review.
2. Requirements review (needs, constraints, measurable criteria).
3. Architecture and interface review.
4. Integration readiness review.
5. Verification readiness and release review.

Approved changes will use GitHub issues, feature branches, peer-reviewed pull requests, and versioned releases. The default branch remains the reviewed baseline.

## 7. Definition of successful completion

- A reproducible direct C++/Simulink closed-loop SIL demonstration satisfying the confirmed academic constraints.
- An integrated, bounded perception-driven mission that changes its decisions based on observations, plus independently designed and evaluated runtime supervision, subject to technical feasibility.
- A requirements-to-architecture-to-test traceability chain with reviewed acceptance criteria.
- A reusable test automation framework with automated execution, repeatable scenarios, fault handling checks, results, and reproducible failure evidence.
- A reviewed repository with build/run instructions, experimental results, known limitations, and a tagged software release.

These are planned outcomes, not claims of achieved performance. Numerical acceptance criteria will be derived and baselined during requirements development and feasibility testing.

## 8. Feasibility and open items

| ID | Observation / open item | Impact | Next action |
|---|---|---|---|
| F-001 | MATLAB R2026b (26.2) is installed; the supplied product inventory lists MATLAB only. | Simulink SIL cannot be assumed available. | Check license entitlement and add Simulink for the same release; run a minimal model. |
| F-002 | `mex -setup cpp` reports "Supported compiler not detected." | Compiled C++ integration is not yet demonstrated. | Identify OS and install/configure a MathWorks-supported C++ compiler; compile a minimal test. |
| F-003 | ROS Toolbox and specialist camera/simulation tools are not listed as installed. | Robotics and camera integration paths remain conditional. | Check entitlement and prove a minimal ROS 2 / image-data exchange, or select a justified alternative. |
| F-004 | Details of the instructor's compiled-library and ROS 2 interface expectations remain unconfirmed. | Architecture choice could conflict with mandated SIL. | Obtain instructor confirmation; keep a direct SIL baseline. |
| F-005 | Stakeholder needs, numerical acceptance limits, and responsibility allocation are not yet baselined. | Risk of scope creep or unverifiable requirements. | Conduct stakeholder elicitation and a team concept review. |

## 9. Review decision

**Pending:** Team agrees on the proposed product vision, scope, workstreams, and feasibility actions before baselining this charter.

**Next artifact:** Concept of Operations (ConOps) and stakeholder needs register. Requirements engineering can proceed while toolchain feasibility items are resolved, but no tool-dependent implementation is declared ready until verified.
