import LeanVerify.Transitions
namespace LeanVerify
def humanity_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= humanity_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
