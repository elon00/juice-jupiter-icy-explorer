import LeanVerify.State
namespace LeanVerify
def juice_jupiter_icy_explorerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * juice_jupiter_icy_explorerUnitCostWei then none
  else if st.totalSupply + amount > juice_jupiter_icy_explorerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def juice_jupiter_icy_explorerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
