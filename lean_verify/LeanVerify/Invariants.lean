import LeanVerify.Transitions
namespace LeanVerify
def voltax_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voltax_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
