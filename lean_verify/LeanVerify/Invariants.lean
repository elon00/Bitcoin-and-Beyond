import LeanVerify.Transitions
namespace LeanVerify
def bitcoin_and_beyondSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bitcoin_and_beyondMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
