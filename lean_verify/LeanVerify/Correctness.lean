import LeanVerify.Security
namespace LeanVerify
theorem felis_quantum_reflex_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : felis_quantum_reflexMint st amt val = some st') :
    st'.totalSupply <= felis_quantum_reflexMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold felis_quantum_reflexMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem felis_quantum_reflex_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : felis_quantum_reflexMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold felis_quantum_reflexMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
