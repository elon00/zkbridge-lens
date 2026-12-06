import LeanVerify.Transitions
namespace LeanVerify
def zkbridge_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkbridge_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
