import LeanVerify.Transitions
namespace LeanVerify
def bufferx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bufferx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
