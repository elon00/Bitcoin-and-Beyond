import LeanVerify.Security
namespace LeanVerify
theorem bitcoin_and_beyond_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bitcoin_and_beyondMint st amt val = some st') :
    st'.totalSupply <= bitcoin_and_beyondMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bitcoin_and_beyondMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bitcoin_and_beyond_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bitcoin_and_beyondMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bitcoin_and_beyondMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
