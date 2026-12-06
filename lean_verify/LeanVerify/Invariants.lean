import LeanVerify.Transitions
namespace LeanVerify
def tachyonic_anti_latencySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tachyonic_anti_latencyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
