import LeanVerify.Correctness
namespace LeanVerify
def felis_quantum_reflexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (felis_quantum_reflexMint felis_quantum_reflexInit 2 (2 * felis_quantum_reflexUnitCostWei)).isSome = true := by decide
example : felis_quantum_reflexMint { felis_quantum_reflexInit with locked := 2 } 1 felis_quantum_reflexUnitCostWei = none := by decide
example : felis_quantum_reflexAcceptOwner felis_quantum_reflexInit 0 = none := by decide
end LeanVerify
