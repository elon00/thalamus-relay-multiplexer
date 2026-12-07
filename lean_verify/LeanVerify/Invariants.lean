import LeanVerify.Transitions
namespace LeanVerify
def thalamus_relay_multiplexerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thalamus_relay_multiplexerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
