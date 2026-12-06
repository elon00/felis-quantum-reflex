import LeanVerify.Invariants
namespace LeanVerify
theorem felis_quantum_reflex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : felis_quantum_reflexMint st amt val = none := by
  simp [felis_quantum_reflexMint, hLock]

theorem felis_quantum_reflex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * felis_quantum_reflexUnitCostWei) : felis_quantum_reflexMint st amt val = none := by
  unfold felis_quantum_reflexMint
  simp [Nat.not_le_of_lt hUnder]

theorem felis_quantum_reflex_zero_owner_rejected (st : ContractState) :
    felis_quantum_reflexAcceptOwner st 0 = none := by
  simp [felis_quantum_reflexAcceptOwner]
end LeanVerify
