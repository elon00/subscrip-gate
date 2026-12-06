import LeanVerify.Transitions
namespace LeanVerify
def subscrip_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= subscrip_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
