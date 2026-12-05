# CP2K RI-RS k-point benchmarks: GW and RPA

This repository contains the input and output of six CP2K calculations with low-scaling GW and RPA with k-points,
based on the resolution of the identity with real-space fitting (RI-RS):
G<sub>0</sub>W<sub>0</sub>@PBE+SOC band gaps of a MoS<sub>2</sub> monolayer, a WSe<sub>2</sub> monolayer, Si and
TiO<sub>2</sub> anatase, the RPA@PBE correlation energy of Si, and the RPA@PBE correlation energy of the metal Al at
an electronic temperature of 1000 K.
The calculations are meant as examples and benchmarks for RI-RS GW and RPA with k-points in CP2K.

- **Machine:** Noctua 2 at PC2 Paderborn, nodes with 2 × AMD EPYC 7763 (128 cores per node, 768 GB RAM per node)
- **Layout:** 8 OpenMP threads per MPI rank, i.e. (cores / 8) MPI ranks × 8 OpenMP threads (16 MPI ranks per node).

## Results

G<sub>0</sub>W<sub>0</sub>@PBE+SOC band gaps (direct gap at K for the monolayers, indirect gap for Si and anatase):

| Case | System | Basis | k-mesh | Cores | Wall time (s) | Gap (eV) |
|---|---|---|---|---|---|---|
| [1](1_GW_MoS2_monolayer_aug-SZ2/) | MoS₂ monolayer | aug-SZV-MOLOPT-GTH-tier-2 | 16x16x1 | 128 | 56 | 2.361 |
| [2](2_GW_WSe2_monolayer_aug-TZ2/) | WSe₂ monolayer | aug-TZVP-MOLOPT-GTH-tier-2 | 16x16x1 | 256 | 358 | 1.971 |
| [3](3_GW_Si_aug-SZ2/) | Si | aug-SZV-MOLOPT-GTH-tier-2 | 12x12x12 | 256 | 198 | 1.104 |
| [4](4_GW_TiO2_anatase_aug-TZ2/) | TiO₂ anatase | aug-TZVP-MOLOPT-GTH-tier-2 | 12x12x12 | 1024 | 6907 | 3.818 |

RPA@PBE correlation energies *E*<sub>c</sub>:

| Case | System | Basis | k-mesh | Electronic temperature | Cores | Wall time (s) | *E*<sub>c</sub> (eV) |
|---|---|---|---|---|---|---|---|
| [5](5_RPA_Si_ccGRB-Q/) | Si | ccGRB-Q-q4 | 8x8x8 | 0 K | 128 | 185 | -11.458 |
| [6](6_RPA_Al_ccGRB-Q_1000K/) | Al (metal) | ccGRB-Q-q3 | 12x12x12 | 1000 K | 128 | 601 | -4.876 |
