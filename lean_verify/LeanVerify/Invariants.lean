import LeanVerify.Transitions
namespace LeanVerify
def futarch_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= futarch_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
