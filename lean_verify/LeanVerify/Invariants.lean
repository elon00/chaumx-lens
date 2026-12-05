import LeanVerify.Transitions
namespace LeanVerify
def chaumx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chaumx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
