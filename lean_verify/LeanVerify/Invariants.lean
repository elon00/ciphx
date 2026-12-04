import LeanVerify.Transitions
namespace LeanVerify
def ciphxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ciphxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
