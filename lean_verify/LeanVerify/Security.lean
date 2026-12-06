import LeanVerify.Invariants
namespace LeanVerify
theorem juice_jupiter_icy_explorer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : juice_jupiter_icy_explorerMint st amt val = none := by
  simp [juice_jupiter_icy_explorerMint, hLock]

theorem juice_jupiter_icy_explorer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * juice_jupiter_icy_explorerUnitCostWei) : juice_jupiter_icy_explorerMint st amt val = none := by
  unfold juice_jupiter_icy_explorerMint
  simp [Nat.not_le_of_lt hUnder]

theorem juice_jupiter_icy_explorer_zero_owner_rejected (st : ContractState) :
    juice_jupiter_icy_explorerAcceptOwner st 0 = none := by
  simp [juice_jupiter_icy_explorerAcceptOwner]
end LeanVerify
