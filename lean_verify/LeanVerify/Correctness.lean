import LeanVerify.Security
namespace LeanVerify
theorem tachyonic_anti_latency_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tachyonic_anti_latencyMint st amt val = some st') :
    st'.totalSupply <= tachyonic_anti_latencyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tachyonic_anti_latencyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tachyonic_anti_latency_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tachyonic_anti_latencyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tachyonic_anti_latencyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
