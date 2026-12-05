import LeanVerify.Transitions
namespace LeanVerify
def truxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= truxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
