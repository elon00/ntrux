import LeanVerify.Transitions
namespace LeanVerify
def ntruxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ntruxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
