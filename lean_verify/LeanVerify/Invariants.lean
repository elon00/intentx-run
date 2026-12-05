import LeanVerify.Transitions
namespace LeanVerify
def intentx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= intentx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
