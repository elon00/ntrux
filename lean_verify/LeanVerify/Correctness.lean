import LeanVerify.Security
namespace LeanVerify
theorem ntrux_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ntruxMint st amt val = some st') :
    st'.totalSupply <= ntruxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ntruxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ntrux_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ntruxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ntruxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
