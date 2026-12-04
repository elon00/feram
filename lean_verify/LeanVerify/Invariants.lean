import LeanVerify.Transitions
namespace LeanVerify
def feramSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= feramMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
