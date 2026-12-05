import LeanVerify.Transitions
namespace LeanVerify
def lexicon_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lexicon_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
