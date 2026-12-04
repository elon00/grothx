import LeanVerify.Transitions
namespace LeanVerify
def grothxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= grothxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
