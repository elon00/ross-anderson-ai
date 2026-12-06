import LeanVerify.Transitions
namespace LeanVerify
def ross_anderson_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ross_anderson_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
