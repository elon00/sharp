import LeanVerify.Transitions
namespace LeanVerify
def sharpSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sharpMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
