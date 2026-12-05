import LeanVerify.Transitions
namespace LeanVerify
def cryptopkg_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cryptopkg_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
