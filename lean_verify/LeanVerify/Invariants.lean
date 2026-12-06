import LeanVerify.Transitions
namespace LeanVerify
def james_webb_spectral_calibSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= james_webb_spectral_calibMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
