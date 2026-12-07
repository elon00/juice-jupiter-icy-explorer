import LeanVerify.Correctness
namespace LeanVerify
def juice_jupiter_icy_explorerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (juice_jupiter_icy_explorerMint juice_jupiter_icy_explorerInit 2 (2 * juice_jupiter_icy_explorerUnitCostWei)).isSome = true := by decide
example : juice_jupiter_icy_explorerMint { juice_jupiter_icy_explorerInit with locked := 2 } 1 juice_jupiter_icy_explorerUnitCostWei = none := by decide
example : juice_jupiter_icy_explorerAcceptOwner juice_jupiter_icy_explorerInit 0 = none := by decide
end LeanVerify
