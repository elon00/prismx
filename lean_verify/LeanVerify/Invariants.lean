import LeanVerify.Transitions
namespace LeanVerify
def prismxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= prismxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
