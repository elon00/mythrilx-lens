import LeanVerify.Transitions
namespace LeanVerify
def mythrilx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mythrilx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
