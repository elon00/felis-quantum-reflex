-- Grounded in felis-quantum-reflex (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def felis_quantum_reflexUnitCostWei : Nat := 100000
def felis_quantum_reflexMaxCap : Nat := 10000
def felis_quantum_reflexDecimals : Nat := 18
inductive FelisQuantumReflexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
