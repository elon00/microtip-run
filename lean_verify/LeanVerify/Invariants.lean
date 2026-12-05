import LeanVerify.Transitions
namespace LeanVerify
def microtip_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= microtip_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
