import LeanVerify.Transitions
namespace LeanVerify
def felis_quantum_reflexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= felis_quantum_reflexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
