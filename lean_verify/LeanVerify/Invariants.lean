import LeanVerify.Transitions
namespace LeanVerify
def spacetime_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spacetime_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
