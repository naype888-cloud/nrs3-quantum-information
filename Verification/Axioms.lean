import NRS3QuantumInformation

/-! Seuls `propext`, `Classical.choice` et `Quot.sound` sont attendus. -/

open NRS3QuantumInformation

#print axioms CutCost.erase_eq_kT_entropy
#print axioms CutCost.one_bit_one_landauer
#print axioms CutCost.eraseCost_pos
#print axioms CutCost.eraseCost_mono
#print axioms CutCost.eraseCost_add
#print axioms CutCost.horizon_ge_bits
#print axioms CutCost.eraseCost_le_horizon
#print axioms CutCost.landauer_le_cost_le_horizon
#print axioms BitErasure.bitArea_pos
#print axioms BitErasure.bit_entropy_eq_log2
#print axioms BitErasure.entropy_eq_bits_mul_log2
#print axioms BitErasure.bits_of_N_bitAreas
#print axioms BitErasure.erase_bit_costs_landauer
#print axioms BitErasure.erase_boundary_costs_bits_landauer
#print axioms BitErasure.erase_N_bits_costs_N_landauer
#print axioms BitErasure.erase_cost_pos
#print axioms HorizonCost.bhEntropy_bitArea
#print axioms HorizonCost.tGH_pos
#print axioms HorizonCost.horizonBitEnergy_pos
#print axioms HorizonCost.chain_eq
#print axioms HorizonCost.clausius_density
#print axioms HorizonCost.erase_bit_costs_horizonBitEnergy
#print axioms HorizonCost.erase_N_bits_cost
#print axioms HorizonCost.horizonBitEnergy_mono
#print axioms HorizonCost.horizonBitEnergy_formula
