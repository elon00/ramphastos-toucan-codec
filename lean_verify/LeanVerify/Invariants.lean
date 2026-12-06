import LeanVerify.Transitions
namespace LeanVerify
def ramphastos_toucan_codecSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ramphastos_toucan_codecMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
