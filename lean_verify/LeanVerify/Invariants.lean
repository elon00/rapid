import LeanVerify.Transitions
namespace LeanVerify
def rapidSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rapidMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
