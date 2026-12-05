import LeanVerify.Transitions
namespace LeanVerify
def soverSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= soverMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
