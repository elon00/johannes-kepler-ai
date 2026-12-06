import LeanVerify.Transitions
namespace LeanVerify
def johannes_kepler_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= johannes_kepler_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
