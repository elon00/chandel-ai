import LeanVerify.Security
namespace LeanVerify
theorem chandel_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chandel_aiMint st amt val = some st') :
    st'.totalSupply <= chandel_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chandel_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chandel_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chandel_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chandel_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
