import LeanVerify.Security
namespace LeanVerify
theorem juice_jupiter_icy_explorer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : juice_jupiter_icy_explorerMint st amt val = some st') :
    st'.totalSupply <= juice_jupiter_icy_explorerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold juice_jupiter_icy_explorerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem juice_jupiter_icy_explorer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : juice_jupiter_icy_explorerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold juice_jupiter_icy_explorerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
