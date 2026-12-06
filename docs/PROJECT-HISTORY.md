# rand0 → SPARK: project continuity record

## Migration principle

rand0 was an arbitrary repository name, not the intended product identity. SPARK is now the canonical project and repository. The original rand0 repository remains unchanged as a historical source and backup. Its original root application, Little Universe, is preserved under projects/little-universe/; the SPARK engineering platform lives at the repository root.

## Product and architecture decisions

- SPARK is the main standalone repository: cloning TRomeoPrince/SPARK provides the engineering platform directly.
- Keep engineering disciplines as independent workspaces with a shared shell: Signal Studio, Circuit Bench, Circuit Studio, Network Toolkit, HOP Network Lab, Logic Lab and Field Notebook.
- Preserve working calculations and solvers when adding interfaces or models. Extend existing engines rather than creating duplicate disconnected engines.
- Keep the core browser labs offline-capable and dependency-light, with no account, telemetry, API keys or external service requirement.
- Educational models must state assumptions and limitations. Do not describe simplified solvers as full SPICE or real packet emulation.
- The Windows launcher starts the local server from the repository root and opens SPARK at /.
- Original rand0 contents and historical PRs remain available in the source repository; SPARK is the canonical continuation.

## Engineering milestones carried forward

### Initial SPARK gift (1 December 2026)

Signal generator and animated oscilloscope; series/parallel DC resistor analysis; IPv4/CIDR subnet calculator including /31 and /32; logic gate simulator, truth tables and half-adder; local field notebook with JSON export; responsive light/dark presentation and offline-capable browser shell.

### HOP Network Lab

HOP was created as a separate interactive network teaching environment, then integrated as SPARK's Network Lab. It supports topology editing, hosts, switches and routers, IPv4 configuration, subnet inspection, simulated ping traces, ARP and DHCP teaching flows, multiple router interfaces, multi-router forwarding and simplified VLAN segmentation. It does not send real ICMP/ARP/DHCP traffic.

### Circuit Studio

Circuit Studio added natural-language circuit drafting with explicit assumptions and topology warnings; modified nodal analysis (MNA) for DC operating points; nonlinear Shockley diode support; small-signal AC sweeps and backward-Euler transient analysis; interactive schematic editing with movable parts, terminal wiring and disconnection; drag-and-drop component palette and printable analysis reports.

### Transistor engineering

The BJT work added three-terminal NPN/PNP devices using an isothermal Ebers–Moll model; nonlinear MNA integration for DC, small-signal AC and transient analysis; operating-region classification and collector/base/emitter measurements; common-emitter Q-point worksheets for voltage-divider, fixed-base and emitter-stabilised bias; transistor characteristics and regression tests.

The model does not claim full SPICE/Gummel–Poon fidelity. Early effect, junction capacitances, high-level injection, breakdown, self-heating and manufacturer-specific model cards remain limitations.

### SPARK 2.0 workbench

The second-generation work consolidated the Windows launcher, visual schematic workflow, finite-gain ideal op-amp teaching model, deterministic offline RLC tutor, printable HTML reports and expanded HOP protocol teaching models.

### Workspace design

Circuit Studio was reorganised into focused Overview, Transistor Lab, Circuit Builder and Analysis workspaces. The wider SPARK principle is to keep complex tools task-oriented and independently navigable.

## Original project preserved

The original root application from rand0 was Little Universe, a private offline keepsake for memories and letters. It has been preserved under projects/little-universe/ rather than discarded or confused with SPARK's engineering product. Its original README and source files are included.

## Historical source and discussion references

The original repository remains at https://github.com/TRomeoPrince/rand0. Its merged engineering PRs document implementation discussions and review decisions:

- https://github.com/TRomeoPrince/rand0/pull/1 — initial SPARK engineering desk
- https://github.com/TRomeoPrince/rand0/pull/2 — HOP Network Lab integration
- https://github.com/TRomeoPrince/rand0/pull/3 — Circuit Studio and MNA solver
- https://github.com/TRomeoPrince/rand0/pull/4 — interactive schematic editor
- https://github.com/TRomeoPrince/rand0/pull/5 — SPARK 2.0 workbench upgrades
- https://github.com/TRomeoPrince/rand0/pull/6 — BJT analysis and nonlinear simulation
- https://github.com/TRomeoPrince/rand0/pull/7 — PNP reporting and regression coverage
- https://github.com/TRomeoPrince/rand0/pull/8 — professional Circuit Studio workspaces

These links retain the original PR descriptions and available discussion threads. This document is a continuity map, not a claim that native GitHub conversation history has been rewritten or transferred.

## Ongoing rule

Future engineering requirements, design decisions, bug reports and implementation discussions should be made against TRomeoPrince/SPARK. Consult this record and the linked historical PRs when older rand0 decisions matter. Do not resume development in rand0 unless deliberately maintaining the archive.
