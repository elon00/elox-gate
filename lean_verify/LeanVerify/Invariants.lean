import LeanVerify.Transitions
namespace LeanVerify
def elox_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elox_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
