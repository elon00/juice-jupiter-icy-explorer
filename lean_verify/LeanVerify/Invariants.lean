import LeanVerify.Transitions
namespace LeanVerify
def juice_jupiter_icy_explorerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= juice_jupiter_icy_explorerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
