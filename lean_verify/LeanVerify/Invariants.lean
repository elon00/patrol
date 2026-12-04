import LeanVerify.Transitions
namespace LeanVerify
def patrolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= patrolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
