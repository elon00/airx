import LeanVerify.Transitions
namespace LeanVerify
def airxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= airxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
