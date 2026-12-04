import LeanVerify.Transitions
namespace LeanVerify
def nexusxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nexusxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
