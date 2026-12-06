# CP2K RI-RS k-point benchmarks: GW and RPA

This repository contains the input and output of six CP2K calculations with low-scaling GW and RPA with k-points,
based on the resolution of the identity with real-space fitting (RI-RS):
G<sub>0</sub>W<sub>0</sub>@PBE+SOC band gaps of a MoS<sub>2</sub> monolayer, a WSe<sub>2</sub> monolayer, Si and
TiO<sub>2</sub> anatase, the RPA@PBE correlation energy of Si, and the RPA@PBE correlation energy of the metal Al at
an electronic temperature of 1000 K.
The calculations are meant as examples and benchmarks for RI-RS GW and RPA with k-points in CP2K.

- **Machine:** Noctua2 at PC2 Paderborn, AMD EPYC 7763 (128 cores per node, 768 GB RAM per node)
- **Layout:** 8 OpenMP threads per MPI rank, i.e. (cores / 8) MPI ranks × 8 OpenMP threads.

## Results

G<sub>0</sub>W<sub>0</sub>@PBE+SOC band gaps (direct gap at K for the monolayers, indirect gap for Si and anatase):

| Case | System | Basis | k-mesh | Cores | Wall time (s) | Gap (eV) |
|---|---|---|---|---|---|---|
| [1](01_GW_MoS2_monolayer_aug-SZ2/) | MoS₂ monolayer | aug-SZV-MOLOPT-GTH-tier-2 | 16x16x1 | 128 | 56 | 2.361 |
| [2](02_GW_WSe2_monolayer_aug-TZ2/) | WSe₂ monolayer | aug-TZVP-MOLOPT-GTH-tier-2 | 16x16x1 | 256 | 358 | 1.971 |
| [3](03_GW_Si_aug-SZ2/) | Si | aug-SZV-MOLOPT-GTH-tier-2 | 12x12x12 | 256 | 198 | 1.104 |
| [4](04_GW_TiO2_anatase_aug-TZ2/) | TiO₂ anatase | aug-TZVP-MOLOPT-GTH-tier-2 | 12x12x12 | 1024 | 6907 | 3.818 |

RPA@PBE correlation energies *E*<sub>c</sub>:

| Case | System | Basis | k-mesh | Electronic temperature | Cores | Wall time (s) | *E*<sub>c</sub> (eV) |
|---|---|---|---|---|---|---|---|
| [5](05_RPA_Si_ccGRB-Q/) | Si | ccGRB-Q-q4 | 8x8x8 | 0 K | 128 | 185 | -11.458 |
| [6](06_RPA_Al_ccGRB-Q_1000K/) | Al (metal) | ccGRB-Q-q3 | 12x12x12 | 1000 K | 128 | 601 | -4.876 |

Fast cases for a 32-core performance tester (each below 3 minutes on 32 cores, smaller basis sets and k-meshes than
cases 1-6, so the results are not basis-set converged; case 7 is the input of case 1):

| Case | Method | System | Basis | k-mesh | Cores | Wall time (s) | Result (eV) |
|---|---|---|---|---|---|---|---|
| [7](07_GW_MoS2_monolayer_aug-SZ2_k16/) | G<sub>0</sub>W<sub>0</sub>@PBE+SOC | MoS₂ monolayer | aug-SZV-MOLOPT-GTH-tier-2 | 16x16x1 | 32 | 136 | gap at K 2.361 |
| [8](08_GW_MoS2_monolayer_DZVP-SR_k12/) | G<sub>0</sub>W<sub>0</sub>@PBE+SOC | MoS₂ monolayer | DZVP-MOLOPT-SR-GTH | 12x12x1 | 32 | 46 | gap at K 2.433 |
| [9](09_GW_WSe2_monolayer_aug-SZ2_k12/) | G<sub>0</sub>W<sub>0</sub>@PBE+SOC | WSe₂ monolayer | aug-SZV-MOLOPT-GTH-tier-2 | 12x12x1 | 32 | 78 | gap at K 1.932 |
| [10](10_GW_WSe2_monolayer_DZVP-SR_k12/) | G<sub>0</sub>W<sub>0</sub>@PBE+SOC | WSe₂ monolayer | DZVP-MOLOPT-SR-GTH | 12x12x1 | 32 | 45 | gap at K 2.053 |
| [11](11_GW_Si_aug-SZ2_k8/) | G<sub>0</sub>W<sub>0</sub>@PBE+SOC | Si | aug-SZV-MOLOPT-GTH-tier-2 | 8x8x8 | 32 | 77 | indirect gap 1.086 |
| [12](12_GW_Si_DZVP-SR_k8/) | G<sub>0</sub>W<sub>0</sub>@PBE+SOC | Si | DZVP-MOLOPT-SR-GTH | 8x8x8 | 32 | 39 | indirect gap 1.267 |
| [13](13_RPA_Si_ccGRB-T_k6/) | RPA@PBE | Si | ccGRB-T-q4 | 6x6x6 | 32 | 64 | *E*<sub>c</sub> = -10.637 |
| [14](14_RPA_Si_ccGRB-D_k8/) | RPA@PBE | Si | ccGRB-D-q4 | 8x8x8 | 32 | 16 | *E*<sub>c</sub> = -8.450 |
| [15](15_RPA_Al_ccGRB-T_k12_1000K/) | RPA@PBE, 1000 K | Al (metal) | ccGRB-T-q3 | 12x12x12 | 32 | 161 | *E*<sub>c</sub> = -4.680 |
| [16](16_RPA_Al_ccGRB-D_k12_1000K/) | RPA@PBE, 1000 K | Al (metal) | ccGRB-D-q3 | 12x12x12 | 32 | 38 | *E*<sub>c</sub> = -3.920 |

Cases 7-16 ran with 4 MPI ranks × 8 OpenMP threads, four cases at the same time on one Noctua2 node
(`sbatch -N 1 --ntasks-per-node=4 ../run.sbatch` runs one case alone on 32 cores).

The metallic cases 6, 15 and 16 need RI-RS RPA for metals from the open pull request [cp2k/cp2k#6781](https://github.com/cp2k/cp2k/pull/6781) (commit a38bc84e10); with the current CP2K master they stop in AUTO_RI with "Periodic AUTO_RI k-averaged training requires a finite positive gap". All other cases ran with the current CP2K master (commit 4b1c2b1e14).
