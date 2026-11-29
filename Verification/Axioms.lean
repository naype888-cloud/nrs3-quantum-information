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

#print axioms BitThreshold.CM_two
#print axioms BitThreshold.CM_three
#print axioms BitThreshold.CM_pos_of_four_le
#print axioms BitThreshold.gate_iff
#print axioms BitThreshold.bitArea_pos
#print axioms BitThreshold.bitsAvailable_eq_zero_of_lt
#print axioms BitThreshold.bitsAvailable_eq_zero_of_gate_closed
#print axioms BitThreshold.one_le_bitsAvailable_iff
#print axioms BitThreshold.bitsAvailable_eq_zero_iff
#print axioms BitThreshold.bitsAvailable_mul
#print axioms BitThreshold.bitsAvailable_mono
#print axioms BitThreshold.bitArea_le_iff_entropy
#print axioms BitThreshold.bitArea_le_sq_iff
#print axioms BitThreshold.information_boundary
#print axioms Gnomon.geometricGap_pos_of_four_le

#print axioms GolabGate.gate_iff_sqPi_le
#print axioms GolabGate.gate_iff_not_stable
#print axioms GolabGate.allStable_iff_gate_closed
#print axioms GolabGate.golab_gate
#print axioms NRS3Golab.sqPi_eq_four
#print axioms NRS3Golab.stable_iff
#print axioms NRS3Golab.stable_iff_eq_three
