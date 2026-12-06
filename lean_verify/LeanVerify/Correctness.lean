import LeanVerify.Security
namespace LeanVerify
theorem ramphastos_toucan_codec_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ramphastos_toucan_codecMint st amt val = some st') :
    st'.totalSupply <= ramphastos_toucan_codecMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ramphastos_toucan_codecMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ramphastos_toucan_codec_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ramphastos_toucan_codecMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ramphastos_toucan_codecMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
