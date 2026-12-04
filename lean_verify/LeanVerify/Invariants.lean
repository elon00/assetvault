import LeanVerify.Transitions
namespace LeanVerify
def assetvaultSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assetvaultMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
