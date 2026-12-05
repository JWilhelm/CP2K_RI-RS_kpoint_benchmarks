# CP2K RI-RS k-point benchmarks: GW and RPA

This repository contains the input and output of six CP2K calculations with low-scaling GW and RPA with k-points,
based on the resolution of the identity with real-space fitting (RI-RS):
G<sub>0</sub>W<sub>0</sub>@PBE+SOC band gaps of a MoS<sub>2</sub> monolayer, a WSe<sub>2</sub> monolayer, Si and
TiO<sub>2</sub> anatase, the RPA@PBE correlation energy of Si, and the RPA@PBE correlation energy of the metal Al at
an electronic temperature of 1000 K.
The calculations are meant as examples and benchmarks for RI-RS GW and RPA with k-points in CP2K.

## Setup

- **Code:** the current CP2K master, commit
  [4b1c2b1e14](https://github.com/cp2k/cp2k/commit/4b1c2b1e140411cde664ee5c1dfcf1045f47b5cd) (5 Dec 2026),
  toolchain foss/2025b.
- **Machine:** Noctua 2 at PC2 Paderborn, nodes with 2 × AMD EPYC 7763 (128 cores per node); GW and Si RPA on
  largemem nodes, Al RPA on a normal node (same processors).
- **Layout:** 16 MPI ranks × 8 OpenMP threads per node.
- **Files:** one folder per case with `input.inp` and `output.out`. `run.sbatch` at the top level is the Slurm script
  that was used; the build folder `D` in it must be adapted, and `CP2K_DATA_DIR` must point
  to `cp2k/data`.
- **GW:** all GW parameters are left at their defaults (`AUTO_RI`, `RI_RS` defaults), spin-orbit coupling (SOC) is
  included. The basis sets aug-SZV-MOLOPT-GTH-tier-2 and aug-TZVP-MOLOPT-GTH-tier-2 are taken from
  `BASIS_AUG_MOLOPT_GTH`. The 2D cases report the direct gap at K, the 3D cases the indirect gap.
- **RPA (Si):** basis ccGRB-Q-q4 (correlation-consistent quadruple-zeta basis for GTH pseudopotentials, distributed
  with CP2K), pseudopotential GTH-PBE-q4, k-mesh 8x8x8, lattice constant *a* = 5.431 Å, `EPS_DEFAULT 1e-24`.
- **RPA (Al, metal):** RPA at finite electronic temperature (Fermi-Dirac, 1000 K) from the open pull request
  [cp2k/cp2k#6781](https://github.com/cp2k/cp2k/pull/6781), commit a38bc84e10 on top of 4b1c2b1e14; basis ccGRB-Q-q3,
  pseudopotential GTH-PBE-q3, k-mesh 12x12x12, fcc lattice constant *a* = 4.05 Å, other settings as for Si.

## Results

| Case | Method | System | Basis | k-mesh | Nodes | Cores | MPI × OpenMP | Wall time (s) | Wall time (min) | Core-hours | Result |
|---|---|---|---|---|---|---|---|---|---|---|---|
| [GW_MoS2_monolayer_aug-SZ2](GW_MoS2_monolayer_aug-SZ2/) | G₀W₀@PBE+SOC | MoS₂ monolayer (2D) | aug-SZV-MOLOPT-GTH-tier-2 | 16x16x1 | 1 | 128 | 16 × 8 | 56 | 0.9 | 2 | gap at K 2.361 eV |
| [GW_WSe2_monolayer_aug-TZ2](GW_WSe2_monolayer_aug-TZ2/) | G₀W₀@PBE+SOC | WSe₂ monolayer (2D) | aug-TZVP-MOLOPT-GTH-tier-2 | 16x16x1 | 2 | 256 | 32 × 8 | 358 | 6.0 | 25 | gap at K 1.971 eV |
| [GW_Si_aug-SZ2](GW_Si_aug-SZ2/) | G₀W₀@PBE+SOC | Si (3D) | aug-SZV-MOLOPT-GTH-tier-2 | 12x12x12 | 2 | 256 | 32 × 8 | 198 | 3.3 | 14 | gap 1.104 eV |
| [GW_TiO2_anatase_aug-TZ2](GW_TiO2_anatase_aug-TZ2/) | G₀W₀@PBE+SOC | TiO₂ anatase (3D) | aug-TZVP-MOLOPT-GTH-tier-2 | 12x12x12 | 8 | 1024 | 128 × 8 | 6907 | 115.1 | 1965 | gap 3.818 eV |
| [RPA_Si_ccGRB-Q](RPA_Si_ccGRB-Q/) | RPA@PBE | Si (3D) | ccGRB-Q-q4 | 8x8x8 | 1 | 128 | 16 × 8 | 185 | 3.1 | 7 | *E*<sub>c</sub> = -11.458 eV |
| [RPA_Al_ccGRB-Q_1000K](RPA_Al_ccGRB-Q_1000K/) | RPA@PBE, 1000 K | Al (3D metal) | ccGRB-Q-q3 | 12x12x12 | 1 | 128 | 16 × 8 | 601 | 10.0 | 21 | *E*<sub>c</sub> = -4.876 eV |

Core-hours = nodes × 128 cores × wall time in hours. All energies are given in eV.

## How to run

Inside a case folder, after adapting the paths in `run.sbatch`:

```
sbatch -N <nodes> ../run.sbatch
```
