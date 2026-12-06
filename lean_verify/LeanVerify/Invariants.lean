import LeanVerify.Transitions
namespace LeanVerify
def terminators_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= terminators_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
