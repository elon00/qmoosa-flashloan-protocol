import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_flashloan_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_flashloan_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
