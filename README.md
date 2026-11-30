<div lang="fr">

<div align="center">

# <picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/titre_information_quantique.png"><img src="assets/claro/titre_information_quantique.png" alt="RS^N³ · Information quantique. Effacer un bit de Bekenstein coûte un Landauer." width="100%"></picture>

### Effacer un bit de Bekenstein coûte une unité de Landauer, et sous l'aire du bit ou sous d = 4 il n'y a aucune information : un pont démontré sur Mathlib seul

**Eduardo Nava Hernández**  
*Vérification formelle certifiée en Lean 4 · `0 sorry` · `import Mathlib` uniquement*

[![Lean 4](https://img.shields.io/badge/Lean_4-v4.35.0-blue.svg?style=flat-square)](https://leanprover.github.io/)
[![Mathlib](https://img.shields.io/badge/Mathlib-v4.35.0-2ea44f.svg?style=flat-square)](https://github.com/leanprover-community/mathlib4)
[![Kernel Status](https://img.shields.io/badge/Kernel-0%20sorry%20%7C%20ZFC-brightgreen.svg?style=flat-square)](Verification/Axioms.lean)
[![Horizon bits](https://img.shields.io/badge/nrs3--horizonte--bits-dépôt_source-blue.svg?style=flat-square)](https://github.com/naype888-cloud/nrs3-horizonte-bits)
[![Landauer Carnot](https://img.shields.io/badge/nrs3--landauer--carnot-dépôt_source-blue.svg?style=flat-square)](https://github.com/naype888-cloud/nrs3-landauer-carnot)
[![Golab](https://img.shields.io/badge/nrs3--golab-dépôt_source-blue.svg?style=flat-square)](https://github.com/naype888-cloud/nrs3-golab)

</div>

---

> ### 🏛️ Ce qui distingue ce dépôt de code : un pont exact entre le bit d'information de l'horizon et le coût de Landauer
>
> Le dépôt de code `nrs3-horizonte-bits` établit combien de bits porte une frontière et que l'entropie du cube de de Sitter les majore. Le dépôt de code `nrs3-landauer-carnot` établit que perdre de l'entropie coûte de la chaleur. Ce dépôt de code les relie : le bit de Bekenstein est le quantum d'aire a₀ = 4 ℓ² ln 2, il porte l'entropie ln 2, et l'effacer coûte au moins une unité de Landauer k_B T ln 2. Au bord de l'horizon cosmologique, cette unité vaut ħH ln 2 / 2π.
>
> <div align="center">
> <picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/plaque_quantum_information_master.png"><img src="assets/claro/plaque_quantum_information_master.png" alt="Plaque maîtresse : le bit de l'horizon coûte E_bit = k_B T_GH ln 2 = ħH ln 2 / 2π = H c³ a₀ / (8π G) à effacer" width="860"></picture>
> </div>
>
> **1 · Le bit a une aire.** Pour ℓ ≠ 0 : S(a₀) = a₀ / (4ℓ²) = ln 2, et N quanta d'aire valent exactement N bits.
>
> **2 · Effacer N bits coûte N unités de Landauer.** Le théorème de Landauer donne T · (k_B · S) ≤ Q ; il en découle N k_B T ln 2 ≤ Q.
>
> **3 · L'horizon cosmologique fixe la température.** Avec T_GH = ħH / (2π k_B) : Q ≥ N · H c³ a₀ / (8π G), et H c³ a₀ / (8π G) = ħH ln 2 / 2π > 0.
>
> **4 · Le seuil du bit.** Pour d ≥ 2, la porte C_M(d) = C_N(d)² − 1 est ouverte si et seulement si d ≥ 4. Avec la porte ouverte, le nombre de bits d'une frontière d'aire A est la partie entière de A / a₀ ; porte fermée, aucun ; un bit apparaît si et seulement si d ≥ 4 et a₀ ≤ A.
>
> **5 · Un seul 4.** Gołąb (π_sq = 4), Ehrenfest (orbite stable si et seulement si d < 4) et la constante de cohérence (C_M(d) > 0 si et seulement si d ≥ 4) portent le même nombre : C_M(d) > 0 si et seulement si π_sq ≤ d.
>
> **6 · Aucune dépendance au-delà de Mathlib.** Chaque module Lean importe uniquement `Mathlib` ; les 47 énoncés vérifiés dépendent seulement de `[propext, Classical.choice, Quot.sound]`.

---

> ### 🎯 Le seuil du bit : la porte C_M(d) et l'aire a₀
>
> <div align="center">
> <picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/plaque_quantum_information_seuil.png"><img src="assets/claro/plaque_quantum_information_seuil.png" alt="Plaque du seuil : le nombre de bits vaut la partie entière de A sur a₀ quand la porte C_M(d) est positive, zéro sinon ; un bit si et seulement si d ≥ 4 et a₀ ≤ A" width="860"></picture>
> </div>
>
> Le côté de la case du bit vaut 2 ℓ_P √(ln 2) : avant ce côté, ou avant d = 4, aucune information n'est disponible.

---

## ⚡ Résumé formel

*Convention : dans `BitErasure`, l'entropie S est mesurée en unités de k_B (donc S(a₀) = ln 2) ; dans `HorizonCost`, k_B, G, ħ, c sont des réels strictement positifs et S(A) = k_B c³ A / (4 G ħ). Dans `BitThreshold` et `GolabGate`, G, ħ, c sont strictement positifs et d ≥ 2 (en d = 0 la formule fermée donne C_M = 1, cas dégénéré sans espace de Hilbert). Dans les deux premiers cas la prémisse de Landauer est notée `hQ` : T · k_B · ΔS ≤ Q pour une perte d'entropie ΔS ; c'est la conclusion du théorème de Landauer.*

* **Coupe de frontière.** Une coupe de dy · dz · k bits a l'entropie (dy · dz · k) ln 2 et son effacement coûte k_B T fois cette entropie ; l'entropie du cube de de Sitter la majore dès que 2 ≤ M. Module : [`CutCost.lean`](NRS3QuantumInformation/CutCost.lean) (`erase_eq_kT_entropy`, `one_bit_one_landauer`, `horizon_ge_bits`, `eraseCost_le_horizon`, `landauer_le_cost_le_horizon`).
* **Quantum d'aire et coût d'un bit.** Pour ℓ ≠ 0, un quantum d'aire porte l'entropie ln 2, et l'effacement de N bits coûte au moins N unités de Landauer. Module : [`BitErasure.lean`](NRS3QuantumInformation/BitErasure.lean) (`bit_entropy_eq_log2`, `bits_of_N_bitAreas`, `erase_bit_costs_landauer`, `erase_N_bits_costs_N_landauer`).
* **Constante de cohérence.** Copie du fichier `D8_Szego.lean` de `nava-robertson-schrodinger`, qui importe uniquement Mathlib : C_N(d)² en forme fermée, fonction de π/(d + 1) = θ_d ; égal à 1 en d = 2, 3 et strictement supérieur à 1 dès d ≥ 4. Module : [`CoherenceConstant.lean`](NRS3QuantumInformation/CoherenceConstant.lean) (`CoherenceConstantSq_two`, `CoherenceConstantSq_three`, `one_lt_CoherenceConstantSq`, `geometricGap_pos_of_four_le`).
* **Seuil du bit.** La porte C_M(d) = C_N(d)² − 1 > 0 est ouverte si et seulement si d ≥ 4 ; le nombre de bits d'une frontière d'aire A est la partie entière de A / a₀ avec la porte ouverte, 0 sinon ; seuil en aire, en entropie et en côté. Module : [`BitThreshold.lean`](NRS3QuantumInformation/BitThreshold.lean) (`gate_iff`, `one_le_bitsAvailable_iff`, `bitsAvailable_eq_zero_of_lt`, `bitsAvailable_eq_zero_of_gate_closed`, `bitsAvailable_mul`, `bitArea_le_iff_entropy`, `bitArea_le_sq_iff`, `information_boundary`).
* **Gołąb : le π du carré.** Copie du fichier de `nrs3-golab`, qui importe uniquement Mathlib : π_sq = 4 pour la norme du carré. Module : [`Golab/Hexagon.lean`](NRS3QuantumInformation/Golab/Hexagon.lean) (`sqPi_eq_four`, `golab_extremes`).
* **Ehrenfest : la stabilité.** Copie du fichier de `nrs3-golab`, qui importe uniquement Mathlib : orbite circulaire stable si et seulement si d < 4. Module : [`Golab/OrbitStability.lean`](NRS3QuantumInformation/Golab/OrbitStability.lean) (`stable_iff`, `stable_iff_eq_three`).
* **Le même nombre 4.** La porte est ouverte exactement quand d ≥ π_sq, et exactement quand l'orbite circulaire n'est plus stable. Module : [`GolabGate.lean`](NRS3QuantumInformation/GolabGate.lean) (`gate_iff_sqPi_le`, `gate_iff_not_stable`, `allStable_iff_gate_closed`, `golab_gate`).
* **Bit de l'horizon cosmologique.** Avec la température de Gibbons–Hawking, le coût minimal d'un bit vaut H c³ a₀ / (8π G) = ħH ln 2 / 2π. Module : [`HorizonCost.lean`](NRS3QuantumInformation/HorizonCost.lean) (`chain_eq`, `clausius_density`, `erase_bit_costs_horizonBitEnergy`, `erase_N_bits_cost`, `horizonBitEnergy_formula`).

---

## 🧭 Comment les dépôts de code se joignent

Les deux dépôts de code sources gardent leur propre chaîne de compilation : `nrs3-horizonte-bits` repose sur `nava-robertson-schrodinger` et `nrs3-landauer-carnot` repose sur Physlib, avec deux versions de Lean différentes. Ce dépôt de code n'importe aucun des deux. Il reprend les mêmes formules sous forme de définitions sur Mathlib, et le lien se lit dans le tableau : même formule, même énoncé. Pour la constante de cohérence et Gołąb, les fichiers sources n'importent que Mathlib : ils sont copiés tels quels, avec leurs déclarations, dans `NRS3QuantumInformation/CoherenceConstant.lean` et `NRS3QuantumInformation/Golab/`.

<details>
<summary><b>🧭 Comment les dépôts de code se joignent (6 lignes) — <i>Cliquer pour déplier</i></b></summary>
<br>

| Objet | Dépôt source et déclaration | Ici |
|:---|:---|:---|
| Entropie d'une coupe de dy · dz · k bits | `nrs3-horizonte-bits` : `transverseEntropy`, `transverseEntropy_eq_log` | `CutCost.transverseEntropy` |
| Entropie du cube de de Sitter | `nrs3-horizonte-bits` : `cubeEntropy`, `cubeEntropy_ge_transverseEntropy` | `CutCost.cubeEntropy`, `CutCost.horizon_ge_bits` (avec M à la place du nombre de croisements) |
| Aire d'un bit : 4 ℓ² ln 2 | `nrs3-horizonte-bits` : `minkowskiFiberArea`, `bekenstein_bit_area_eq_fiber_area` | `BitErasure.bitArea`, `HorizonCost.bitArea` |
| Landauer : T · k_B · ΔS ≤ Q pour une perte d'entropie ΔS | `nrs3-landauer-carnot` : `MState.landauer_temperature`, `MState.landauer_bit` | prémisse `hQ` de `BitErasure` et `HorizonCost` |
| Constante de cohérence C_N(d)² et positivité dès d ≥ 4 | `nava-robertson-schrodinger` : `Gnomon.CoherenceConstantSq`, `Gnomon.one_lt_CoherenceConstantSq` (`D8_Szego.lean`) | `CoherenceConstant.lean` (copie du fichier) |
| π_sq = 4 et stabilité d < 4 | `nrs3-golab` : `sqPi_eq_four`, `stable_iff` | `Golab/Hexagon.lean`, `Golab/OrbitStability.lean` (copies des fichiers) |

</details>

**Le pont exact.** Les théorèmes du dépôt de code ont tous la forme : si T · (k_B · S) ≤ Q, où S est l'entropie portée par N quanta d'aire, alors Q ≥ N · (une unité de Landauer). La prémisse `hQ` est précisément la conclusion de `MState.landauer_temperature` pour une perte d'entropie S ; ce théorème est démontré dans `nrs3-landauer-carnot`, sur Physlib. Ici `hQ` est la donnée d'entrée nommée, ce qui garde le dépôt de code sur Mathlib seul. Le dépôt de code part du théorème de Landauer et démontre ce qu'il implique pour les bits de l'horizon.

---

## 📐 Démonstration constructive en six étapes

<div align="center">
<picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/plaque_quantum_information_etapes.png"><img src="assets/claro/plaque_quantum_information_etapes.png" alt="L'échelle déductive : six étapes, de la coupe de frontière au seuil du bit et à Gołąb" width="860"></picture>
</div>

### Étape 1 : La coupe de frontière

> **Proposition 1.1 (coût d'une coupe).** Pour k_B, T > 0 et dy, dz, k ≥ 1 : le coût d'effacement (dy · dz · k) k_B T ln 2 vaut k_B T fois l'entropie de la coupe et dépasse une unité de Landauer. Si 2 ≤ M, ce coût est majoré par k_B T fois l'entropie du cube de de Sitter dy · dz · (k ln M).

<div align="center">
<picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/plaque_quantum_information_etape1.png"><img src="assets/claro/plaque_quantum_information_etape1.png" alt="Étape 1 : le coût d'une coupe de frontière est k_B T fois son entropie, majoré par k_B T fois l'entropie du cube" width="860"></picture>
</div>

*Module formel :* [`CutCost.lean`](NRS3QuantumInformation/CutCost.lean) (`erase_eq_kT_entropy`, `one_bit_one_landauer`, `horizon_ge_bits`, `eraseCost_le_horizon`). Démonstration : calcul direct sur les réels, la majoration vient de ln 2 ≤ ln M.

### Étape 2 : Le quantum d'aire

> **Proposition 2.1 (le bit a une aire).** Pour ℓ ≠ 0 : l'entropie de Bekenstein–Hawking S(A) = A / (4ℓ²) du quantum a₀ = 4 ℓ² ln 2 vaut exactement ln 2, et N quanta d'aire valent exactement N bits.

<div align="center">
<picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/plaque_quantum_information_etape2.png"><img src="assets/claro/plaque_quantum_information_etape2.png" alt="Étape 2 : le quantum d'aire a₀ = 4 ℓ² ln 2 porte l'entropie ln 2 et N quanta valent N bits" width="860"></picture>
</div>

*Module formel :* [`BitErasure.lean`](NRS3QuantumInformation/BitErasure.lean) (`bit_entropy_eq_log2`, `bits_of_N_bitAreas`). Démonstration : simplification de fractions avec ℓ ≠ 0 et ln 2 > 0.

### Étape 3 : Landauer sous forme de Clausius

> **Proposition 3.1 (N bits, N unités de Landauer).** Soit Q la chaleur cédée au bain à la température T. Pour ℓ ≠ 0, la prémisse de Landauer T · (k_B · S(N a₀)) ≤ Q entraîne N k_B T ln 2 ≤ Q. Pour N = 1 : effacer un bit coûte au moins k_B T ln 2.

<div align="center">
<picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/plaque_quantum_information_etape3.png"><img src="assets/claro/plaque_quantum_information_etape3.png" alt="Étape 3 : la prémisse de Landauer T k_B S(N a₀) ≤ Q entraîne N k_B T ln 2 ≤ Q" width="860"></picture>
</div>

*Module formel :* [`BitErasure.lean`](NRS3QuantumInformation/BitErasure.lean) (`erase_bit_costs_landauer`, `erase_boundary_costs_bits_landauer`, `erase_N_bits_costs_N_landauer`). Démonstration : l'étape 2 réduit S(N a₀) à N ln 2.

### Étape 4 : L'horizon cosmologique

> **Proposition 4.1 (le bit de l'horizon).** Pour k_B, G, ħ, c > 0 et T_GH = ħH / (2π k_B) : la prémisse de Landauer T_GH · S(N a₀) ≤ Q entraîne Q ≥ N · H c³ a₀ / (8π G). De plus H c³ a₀ / (8π G) = ħH ln 2 / 2π, strictement positif pour H > 0, et T_GH · (k_B c³ / (4 G ħ)) = H c³ / (8π G).

<div align="center">
<picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/plaque_quantum_information_etape4.png"><img src="assets/claro/plaque_quantum_information_etape4.png" alt="Étape 4 : à l'horizon cosmologique, Q ≥ N H c³ a₀ / (8π G) = N ħH ln 2 / 2π" width="860"></picture>
</div>

*Module formel :* [`HorizonCost.lean`](NRS3QuantumInformation/HorizonCost.lean) (`chain_eq`, `clausius_density`, `erase_bit_costs_horizonBitEnergy`, `erase_N_bits_cost`, `horizonBitEnergy_formula`, `horizonBitEnergy_mono`). Démonstration : la relation de Clausius par unité d'aire transforme S en énergie.

### Étape 5 : Le seuil du bit

> **Proposition 5.1 (la porte et le seuil).** Pour G, ħ, c > 0 et d ≥ 2, avec a₀ = 4 ℓ_P² ln 2 et ℓ_P² = G ħ / c³ : C_M(d) = C_N(d)² − 1 est nul en d = 2, 3 et strictement positif dès d ≥ 4, donc C_M(d) > 0 si et seulement si d ≥ 4. Le nombre de bits d'une frontière d'aire A est la partie entière de A / a₀ si C_M(d) > 0, et 0 sinon. Ainsi : A < a₀ entraîne 0 bit ; d = 2, 3 entraîne 0 bit ; au moins un bit si et seulement si d ≥ 4 et a₀ ≤ A ; pour d ≥ 4, n quanta d'aire portent exactement n bits.

<div align="center">
<picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/plaque_quantum_information_etape5.png"><img src="assets/claro/plaque_quantum_information_etape5.png" alt="Étape 5 : un bit est disponible si et seulement si d ≥ 4 et a₀ ≤ A ; la porte C_M(d) est nulle en d = 2, 3 et positive dès d ≥ 4" width="860"></picture>
</div>

*Module formel :* [`BitThreshold.lean`](NRS3QuantumInformation/BitThreshold.lean) (`CM_two`, `CM_three`, `CM_pos_of_four_le`, `gate_iff`, `one_le_bitsAvailable_iff`, `bitsAvailable_mul`, `information_boundary`) et [`CoherenceConstant.lean`](NRS3QuantumInformation/CoherenceConstant.lean) (`CoherenceConstantSq_two`, `CoherenceConstantSq_three`, `one_lt_CoherenceConstantSq`). Démonstration : la porte vient des valeurs de C_N(d)² en d = 2, 3 et de sa positivité dès d ≥ 4 ; le reste est la partie entière de A / a₀. En entropie, pour k_B > 0, a₀ ≤ A équivaut à k_B ln 2 ≤ S(A) (`bitArea_le_iff_entropy`) ; en côté, pour a ≥ 0, a₀ ≤ a² équivaut à 2 ℓ_P √(ln 2) ≤ a (`bitArea_le_sq_iff`).

### Étape 6 : Gołąb et la porte

> **Proposition 6.1 (le même nombre 4).** Pour d ≥ 2 : C_M(d) > 0 si et seulement si π_sq ≤ d, où π_sq = 4 est le demi-périmètre du cercle unité de la norme du carré. Pour une orbite circulaire (k > 0, r₀ > 0, L² = k r₀^(4−d)) : C_M(d) > 0 si et seulement si G'(r₀) n'est pas strictement négatif, c'est-à-dire si l'orbite n'est pas stable. Pour d ≥ 3 : toutes les orbites circulaires sont stables si et seulement si la porte est fermée, c'est-à-dire d = 3.

<div align="center">
<picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/plaque_quantum_information_etape6.png"><img src="assets/claro/plaque_quantum_information_etape6.png" alt="Étape 6 : la porte C_M(d) est positive si et seulement si π_sq ≤ d, et si et seulement si l'orbite circulaire n'est pas stable" width="860"></picture>
</div>

*Module formel :* [`GolabGate.lean`](NRS3QuantumInformation/GolabGate.lean) (`gate_iff_sqPi_le`, `gate_iff_not_stable`, `allStable_iff_gate_closed`, `golab_gate`), avec [`Golab/Hexagon.lean`](NRS3QuantumInformation/Golab/Hexagon.lean) (`sqPi_eq_four`) et [`Golab/OrbitStability.lean`](NRS3QuantumInformation/Golab/OrbitStability.lean) (`stable_iff`, `stable_iff_eq_three`). Démonstration : `gate_iff` (étape 5) donne d ≥ 4, `sqPi_eq_four` donne π_sq = 4, et `stable_iff` donne G'(r₀) < 0 si et seulement si d < 4 ; les trois équivalences se recollent par arithmétique sur ℕ.

---

## 📚 Catalogue des modules Lean

<details>
<summary><b>📚 Catalogue des modules Lean (9 lignes) — <i>Cliquer pour déplier</i></b></summary>
<br>

| Module | Théorème principal | Signification | `0 sorry` |
|:---|:---|:---|:---:|
| [`CutCost.lean`](NRS3QuantumInformation/CutCost.lean) | `eraseCost_le_horizon` | coût d'une coupe ≤ k_B T fois l'entropie du cube | ✅ |
| [`BitErasure.lean`](NRS3QuantumInformation/BitErasure.lean) | `erase_N_bits_costs_N_landauer` | N bits coûtent au moins N unités de Landauer | ✅ |
| [`HorizonCost.lean`](NRS3QuantumInformation/HorizonCost.lean) | `erase_N_bits_cost` | N bits de l'horizon coûtent au moins N H c³ a₀ / (8π G) | ✅ |
| [`CoherenceConstant.lean`](NRS3QuantumInformation/CoherenceConstant.lean) | `one_lt_CoherenceConstantSq` | C_N(d)² > 1 dès d ≥ 4, égal à 1 en d = 2, 3 | ✅ |
| [`BitThreshold.lean`](NRS3QuantumInformation/BitThreshold.lean) | `information_boundary` | porte C_M(d) et nombre de bits : zéro sous a₀ ou sous d = 4 | ✅ |
| [`Golab/Hexagon.lean`](NRS3QuantumInformation/Golab/Hexagon.lean) | `sqPi_eq_four` | π_sq = 4 pour la norme du carré | ✅ |
| [`Golab/OrbitStability.lean`](NRS3QuantumInformation/Golab/OrbitStability.lean) | `stable_iff` | orbite circulaire stable si et seulement si d < 4 | ✅ |
| [`GolabGate.lean`](NRS3QuantumInformation/GolabGate.lean) | `golab_gate` | C_M(d) > 0 si et seulement si π_sq ≤ d si et seulement si orbite instable | ✅ |
| [`Verification/Axioms.lean`](Verification/Axioms.lean) | `#print axioms` des 47 énoncés | seuls `propext`, `Classical.choice`, `Quot.sound` | ✅ |

</details>

### Portée

* **Entrée.** Le théorème de Landauer entre par la loi démontrée `hQ` : T · k_B · ΔS ≤ Q pour une perte d'entropie ΔS, établie par `MState.landauer_temperature` dans `nrs3-landauer-carnot`.
* **Température.** T_GH = ħH / (2π k_B), la température de Gibbons–Hawking, fixe l'échelle thermique de l'horizon dans le module `HorizonCost`.
* **Énoncé général.** Les théorèmes sont des identités et des inégalités sur les réels, valables pour toute valeur de H, G, ħ, c ou k_B.
* **Indépendance.** Les modules du pont (`CutCost`, `BitErasure`, `HorizonCost`) restent compilables indépendamment : chacun porte ses propres définitions, avec le même nom pour la même quantité. `BitThreshold` réutilise `HorizonCost.bitArea` et `CoherenceConstant`.
* **Seuil.** Le nombre de bits `bitsAvailable` vaut le plancher de A / a₀ dès que la porte C_M(d) > 0 est ouverte, et zéro en dessous du seuil dimensionnel.
* **Le même nombre 4.** `GolabGate` établit l'équivalence formelle entre le seuil géométrique (`π_sq ≤ d`), l'instabilité orbitale d'Ehrenfest (`4 ≤ d`) et le défaut de cohérence (`C_M(d) > 0`).
* **Copies.** `CoherenceConstant.lean` et `Golab/` sont des copies fidèles de fichiers sources qui importent uniquement Mathlib.

---

## 🏛️ La mosaïque

* [`nrs3-horizonte-bits`](https://github.com/naype888-cloud/nrs3-horizonte-bits) : bits sur les frontières (Bekenstein) et horizon de de Sitter ; source des étapes 1 et 2.
* [`nrs3-landauer-carnot`](https://github.com/naype888-cloud/nrs3-landauer-carnot) : le second principe comme borne spectrale ; source de la prémisse de Landauer de l'étape 3.
* [`nrs3-golab`](https://github.com/naype888-cloud/nrs3-golab) : le π d'un plan normé et la stabilité d'Ehrenfest ; source de l'étape 6.
* [`nava-robertson-schrodinger`](https://github.com/naype888-cloud/nava-robertson-schrodinger) : la constante de cohérence C_N(d) ; source de la porte de l'étape 5.
* [`nrs3-quantum-information`](https://github.com/naype888-cloud/nrs3-quantum-information) : ce dépôt de code, le pont et le seuil sur Mathlib seul.

---

## ⏱️ Chronologie

<details>
<summary><b>⏱️ Chronologie (5 lignes) — <i>Cliquer pour déplier</i></b></summary>
<br>

| Année | Résultat | Étape |
|:---|:---|:---:|
| 2026 | `nrs3-landauer-carnot` : Landauer sur Physlib | 3 |
| 2026 | `nrs3-horizonte-bits` : la coupe de frontière et le quantum d'aire | 1, 2 |
| 2026 | `nrs3-golab` : π_sq = 4 et stabilité d < 4 | 6 |
| 2026 | `nrs3-quantum-information` : le pont sur Mathlib seul | 1 à 4 |
| 2026 | `nrs3-quantum-information` : le seuil du bit et la porte de Gołąb | 5, 6 |

</details>

---

## 🛠️ Compilation et vérification

Lean v4.35.0, Mathlib v4.35.0. Depuis la racine du dépôt de code :

```bash
lake build
bash Verification/axiomas.sh
```

Le script compile les huit modules, imprime les axiomes de chacun des 47 énoncés et échoue si `sorryAx` apparaît. Résultat attendu : `[propext, Classical.choice, Quot.sound]` pour tous.

---

## 📜 Licence

NRS Noncommercial License 1.0.0, voir [`LICENSE`](LICENSE).

<div align="center">

### 🌌 *« Chaque bit de l'horizon a une aire, chaque aire effacée se paie en chaleur, et sous d = 4 il n'y a pas de bit. »*

</div>

</div>
