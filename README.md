<div lang="fr">

<div align="center">

# <picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/titre_information_quantique.png"><img src="assets/claro/titre_information_quantique.png" alt="RS^N³ · Information quantique. Effacer un bit de Bekenstein coûte un Landauer." width="100%"></picture>

### Effacer un bit de Bekenstein coûte une unité de Landauer : un pont démontré sur Mathlib seul

**Eduardo Nava Hernández**  
*Vérification formelle certifiée en Lean 4 · `0 sorry` · `import Mathlib` uniquement*

[![Lean 4](https://img.shields.io/badge/Lean_4-v4.35.0-blue.svg?style=flat-square)](https://leanprover.github.io/)
[![Mathlib](https://img.shields.io/badge/Mathlib-v4.35.0-2ea44f.svg?style=flat-square)](https://github.com/leanprover-community/mathlib4)
[![Kernel Status](https://img.shields.io/badge/Kernel-0%20sorry%20%7C%20ZFC-brightgreen.svg?style=flat-square)](Verification/Axioms.lean)
[![Horizon bits](https://img.shields.io/badge/nrs3--horizonte--bits-dépôt_source-blue.svg?style=flat-square)](https://github.com/naype888-cloud/nrs3-horizonte-bits)
[![Landauer Carnot](https://img.shields.io/badge/nrs3--landauer--carnot-dépôt_source-blue.svg?style=flat-square)](https://github.com/naype888-cloud/nrs3-landauer-carnot)

</div>

---

> ### 🏛️ Ce qui distingue le dépôt : un pont exact entre le bit de l'horizon et le coût de Landauer
>
> Le dépôt `nrs3-horizonte-bits` établit combien de bits porte une frontière et que l'entropie du cube de de Sitter les majore. Le dépôt `nrs3-landauer-carnot` établit que perdre de l'entropie coûte de la chaleur. Ce dépôt les relie : le bit de Bekenstein est le quantum d'aire a₀ = 4 ℓ² ln 2, il porte l'entropie ln 2, et l'effacer coûte au moins une unité de Landauer k_B T ln 2. Au bord de l'horizon cosmologique, cette unité vaut ħH ln 2 / 2π.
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
> **4 · Aucune dépendance au-delà de Mathlib.** Chaque module Lean importe uniquement `Mathlib` ; les 25 théorèmes dépendent seulement de `[propext, Classical.choice, Quot.sound]`.

---

## ⚡ Résumé formel

*Convention : dans `BitErasure`, l'entropie S est mesurée en unités de k_B (donc S(a₀) = ln 2) ; dans `HorizonCost`, k_B, G, ħ, c sont des réels strictement positifs et S(A) = k_B c³ A / (4 G ħ). Dans les deux cas la prémisse de Landauer est notée `hQ` : T · (k_B · entropie perdue) ≤ Q, c'est-à-dire la conclusion du théorème de Landauer.*

* **Coupe de frontière.** Une coupe de dy · dz · k bits a l'entropie (dy · dz · k) ln 2 et son effacement coûte k_B T fois cette entropie ; l'entropie du cube de de Sitter la majore dès que 2 ≤ M. Module : [`CutCost.lean`](NRS3QuantumInformation/CutCost.lean) (`erase_eq_kT_entropy`, `one_bit_one_landauer`, `horizon_ge_bits`, `eraseCost_le_horizon`, `landauer_le_cost_le_horizon`).
* **Quantum d'aire et coût d'un bit.** Pour ℓ ≠ 0, un quantum d'aire porte l'entropie ln 2, et l'effacement de N bits coûte au moins N unités de Landauer. Module : [`BitErasure.lean`](NRS3QuantumInformation/BitErasure.lean) (`bit_entropy_eq_log2`, `bits_of_N_bitAreas`, `erase_bit_costs_landauer`, `erase_N_bits_costs_N_landauer`).
* **Bit de l'horizon cosmologique.** Avec la température de Gibbons–Hawking, le coût minimal d'un bit vaut H c³ a₀ / (8π G) = ħH ln 2 / 2π. Module : [`HorizonCost.lean`](NRS3QuantumInformation/HorizonCost.lean) (`chain_eq`, `clausius_density`, `erase_bit_costs_horizonBitEnergy`, `erase_N_bits_cost`, `horizonBitEnergy_formula`).

---

## 🧭 Comment les trois dépôts se joignent

Les deux dépôts sources gardent leur propre chaîne de compilation : `nrs3-horizonte-bits` repose sur `nava-robertson-schrodinger` et `nrs3-landauer-carnot` repose sur Physlib, avec deux versions de Lean différentes. Ce dépôt n'importe aucun des deux. Il reprend les mêmes formules sous forme de définitions sur Mathlib, et le lien se lit dans le tableau : même formule, même énoncé.

| Objet | Dépôt source et déclaration | Ici |
|:---|:---|:---|
| Entropie d'une coupe de dy · dz · k bits | `nrs3-horizonte-bits` : `transverseEntropy`, `transverseEntropy_eq_log` | `CutCost.transverseEntropy` |
| Entropie du cube de de Sitter | `nrs3-horizonte-bits` : `cubeEntropy`, `cubeEntropy_ge_transverseEntropy` | `CutCost.cubeEntropy`, `CutCost.horizon_ge_bits` (avec M à la place du nombre de croisements) |
| Aire d'un bit : 4 ℓ² ln 2 | `nrs3-horizonte-bits` : `minkowskiFiberArea`, `bekenstein_bit_area_eq_fiber_area` | `BitErasure.bitArea`, `HorizonCost.bitArea` |
| Landauer : T · k_B · (entropie perdue) ≤ chaleur | `nrs3-landauer-carnot` : `MState.landauer_temperature`, `MState.landauer_bit` | prémisse `hQ` de `BitErasure` et `HorizonCost` |

**Le pont exact.** Les théorèmes du dépôt ont tous la forme : si T · (k_B · S) ≤ Q, où S est l'entropie portée par N quanta d'aire, alors Q ≥ N · (une unité de Landauer). La prémisse `hQ` est précisément la conclusion de `MState.landauer_temperature` pour une perte d'entropie S ; ce théorème est démontré dans `nrs3-landauer-carnot`, sur Physlib. Ici `hQ` est la donnée d'entrée nommée, ce qui garde le dépôt sur Mathlib seul. Le dépôt part du théorème de Landauer et démontre ce qu'il implique pour les bits de l'horizon.

---

## 📐 Démonstration constructive en quatre étapes

<div align="center">
<picture><source media="(prefers-color-scheme: dark)" srcset="assets/oscuro/plaque_quantum_information_etapes.png"><img src="assets/claro/plaque_quantum_information_etapes.png" alt="L'échelle déductive : quatre étapes, de la coupe de frontière au coût d'un bit de l'horizon cosmologique" width="860"></picture>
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

---

## 📚 Catalogue des modules Lean

| Module | Théorème principal | Signification | `0 sorry` |
|:---|:---|:---|:---:|
| [`CutCost.lean`](NRS3QuantumInformation/CutCost.lean) | `eraseCost_le_horizon` | coût d'une coupe ≤ k_B T fois l'entropie du cube | ✅ |
| [`BitErasure.lean`](NRS3QuantumInformation/BitErasure.lean) | `erase_N_bits_costs_N_landauer` | N bits coûtent au moins N unités de Landauer | ✅ |
| [`HorizonCost.lean`](NRS3QuantumInformation/HorizonCost.lean) | `erase_N_bits_cost` | N bits de l'horizon coûtent au moins N H c³ a₀ / (8π G) | ✅ |
| [`Verification/Axioms.lean`](Verification/Axioms.lean) | `#print axioms` des 25 théorèmes | seuls `propext`, `Classical.choice`, `Quot.sound` | ✅ |

### Portée

* **Entrée.** Le théorème de Landauer entre par la prémisse nommée `hQ` : T · (k_B · entropie perdue) ≤ Q. Sa démonstration est `MState.landauer_temperature`, dans `nrs3-landauer-carnot`.
* **Température.** T_GH = ħH / (2π k_B), la température de Gibbons–Hawking, est la définition qui fixe l'échelle thermique de l'horizon dans le module `HorizonCost`.
* **Énoncé général.** Les théorèmes sont des identités et des inégalités sur les réels ; ils ne contiennent aucune valeur numérique de H, G, ħ, c ou k_B.
* **Indépendance.** Les trois modules ne s'importent pas entre eux : chacun porte ses propres définitions, avec le même nom pour la même quantité.

---

## 🏛️ La mosaïque

* [`nrs3-horizonte-bits`](https://github.com/naype888-cloud/nrs3-horizonte-bits) : bits sur les frontières (Bekenstein) et horizon de de Sitter ; source des étapes 1 et 2.
* [`nrs3-landauer-carnot`](https://github.com/naype888-cloud/nrs3-landauer-carnot) : le second principe comme borne spectrale ; source de la prémisse de Landauer de l'étape 3.
* [`nrs3-quantum-information`](https://github.com/naype888-cloud/nrs3-quantum-information) : ce dépôt, le pont sur Mathlib seul.

---

## ⏱️ Chronologie

| Année | Résultat | Étape |
|:---|:---|:---:|
| 2026 | `nrs3-landauer-carnot` : Landauer sur Physlib | 3 |
| 2026 | `nrs3-horizonte-bits` : la coupe de frontière et le quantum d'aire | 1, 2 |
| 2026 | `nrs3-quantum-information` : le pont sur Mathlib seul | 1 à 4 |

---

## 🛠️ Compilation et vérification

Lean v4.35.0, Mathlib v4.35.0. Depuis la racine du dépôt :

```bash
lake build
bash Verification/axiomas.sh
```

Le script compile les trois modules, imprime les axiomes de chacun des 25 théorèmes et échoue si `sorryAx` apparaît. Résultat attendu : `[propext, Classical.choice, Quot.sound]` pour tous.

---

## 📜 Licence

NRS Noncommercial License 1.0.0, voir [`LICENSE`](LICENSE).

<div align="center">

### 🌌 *« Chaque bit de l'horizon a une aire, et chaque aire effacée se paie en chaleur. »*

</div>

</div>
