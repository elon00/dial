import LeanVerify.Transitions
namespace LeanVerify
def dialSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dialMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
