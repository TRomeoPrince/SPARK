# SPARK — The Engineer's Desk

> A hands-on engineering workspace for circuits, signals, networks and digital logic.

SPARK is an offline-capable **Computer & Communications Engineering (CCE)** workbench. This repository is the complete, standalone SPARK project: clone it once and the entire engineering workspace is yours. It runs in a modern browser without accounts, telemetry, API keys, npm packages, frameworks or a build step.

## Workspaces

SPARK is organised as a set of focused workspaces rather than one long engineering page.

- **Engineer's Desk** — overview and navigation hub.
- **Signal Studio** — waveform generator and oscilloscope with frequency, amplitude, phase, period, RMS and peak-to-peak measurements.
- **Circuit Bench** — DC series/parallel resistor networks with per-branch voltage, current and power.
- **Circuit Studio** — circuit description, editable schematics, transistor bias/Q-point analysis, nonlinear DC operating point, AC sweep and transient simulation.
- **Engineering Tutor** — deterministic, offline, step-by-step ideal RLC worksheet for series and parallel networks.
- **Network Toolkit** — IPv4/CIDR calculator with network, broadcast, mask, wildcard, usable range and binary display.
- **HOP Network Lab** — editable network topologies, IPv4 configuration, simulated ARP/DHCP exchanges, VLAN segmentation, multi-router forwarding and ping diagnostics.
- **Logic Lab** — AND/OR/XOR/NAND/NOR/XNOR truth tables and half-adder sum/carry.
- **Field Notebook** — local experiment snapshots and reflections, with JSON backup and restore.
- **A little letter** — a personal note for the engineer who keeps learning and making things.

### Circuit Studio

The component palette supports resistors, capacitors, inductors, diodes, independent sources, a finite-gain op-amp and three-terminal NPN/PNP BJTs. The BJT worksheet calculates voltage-divider, fixed-base and emitter-stabilised common-emitter Q-points using an exact Thevenin reduction, including cutoff/active/saturation checks. The nonlinear circuit solver uses an isothermal Ebers-Moll model for DC, small-signal AC and transient analyses; output-characteristic curves can be generated for stepped base currents. The schematic editor supports moving parts, joining terminals into shared nets and disconnecting terminals.

After a successful analysis, **Export report** downloads a self-contained HTML report containing the circuit, node potentials and component results. Open it and choose **Print → Save as PDF**.

## Start SPARK on Windows

1. Clone or download this repository.
2. Open the repository's root folder (the folder containing `Start-SPARK.bat`).
3. Double-click **Start-SPARK.bat**.
4. SPARK opens in your browser.

The launcher requires Python 3. It starts a local-only server from the repository root, checks ports 8080–8090 and chooses the first available one, then opens SPARK. Keep the launcher window open while using SPARK; close it to stop the server.

## Start manually

From the repository root:

```powershell
python -m http.server 8080
```

Open [http://localhost:8080](http://localhost:8080).

A local web server is needed because browsers may block JavaScript modules opened directly with `file://`.

## Tests

Requires Node.js 20+; tests use Node's built-in `node:test` runner and no external packages.

```bash
npm test
```

GitHub Actions checks JavaScript syntax and runs the full test suite on pushes and pull requests.

## GitHub Pages

If GitHub Pages is enabled and publishes the repository root, the application is served from the repository's root URL. Committing the app does not enable or change Pages settings automatically.

## Accuracy and scope

- SPARK is an educational engineering workbench, not calibrated lab equipment, certified design software or a safety tool for physical electronics.
- Circuit Studio uses modified nodal analysis. Supported components are resistors, capacitors, inductors, independent voltage/current sources, a simplified Shockley diode, an isothermal Ebers-Moll NPN/PNP BJT and a finite-open-loop-gain ideal op-amp. The BJT model omits Early effect, junction capacitances, high-level injection, breakdown, self-heating and manufacturer-specific Gummel-Poon parameter cards. The op-amp model omits supply rails, output saturation, slew rate, input offset, bias current and output-current limits.
- AC analysis linearises nonlinear diode and BJT devices around their DC bias points. BJT high-frequency roll-off and transient charge storage are not represented. Transient analysis uses backward Euler. This is SPICE-style teaching software, not a complete SPICE implementation.
- The standalone BJT worksheet uses a constant-VBE / fixed-beta approximation with an exact Thevenin equivalent; the circuit solver uses a separate nonlinear Ebers-Moll model. These are intentionally identified as different approximations.
- The Engineering Tutor is deterministic and offline, not a generative AI assistant. It supports ideal series/parallel RLC calculations, infers topology from wording and lists assumptions. Its source magnitude is treated as peak voltage. Verify the actual wiring and whether the supplied source value is peak or RMS.
- The current component library does not yet include MOSFET models, transformer coupling or general controlled sources.
- HOP simulates ARP resolution, DHCP Discover/Offer/Request/Acknowledgement, basic access VLAN segmentation and directly connected multi-router forwarding. It supports up to eight interfaces per router in the teaching model. It does not send real ICMP, ARP or DHCP packets. VLANs are simplified to one access VLAN per switch; trunk links, per-port VLAN tables and 802.1Q tagging are not modelled. Dynamic routing protocols, MAC learning tables, NAT, TCP and firewalls are outside the current model.
- Network Toolkit uses a 32-bit IPv4 model and handles /31 point-to-point and /32 host routes. Its private/public label refers to RFC 1918 address space, not global routability or allocation status.
- Field Notebook, Circuit Studio's saved circuit and HOP's topology are stored locally in the current browser. Export backups before clearing site data. Data is not synced between browsers or devices.

## Project layout

```text
.
├── index.html
├── assets/                 Main SPARK interface and calculation library
├── circuit-studio/         Circuit editor, solvers, BJT worksheet and tests
├── network-lab/            HOP topology simulator and tests
├── tests/                  Main workbench tests
├── Start-SPARK.bat         Windows launcher
├── Start-SPARK.ps1         Local server launcher
└── package.json
```

**Keep learning. Keep building. Keep the spark.**

*SPARK · MIT License.*
