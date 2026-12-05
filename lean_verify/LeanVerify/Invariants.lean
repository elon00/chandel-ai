import LeanVerify.Transitions
namespace LeanVerify
def chandel_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chandel_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
