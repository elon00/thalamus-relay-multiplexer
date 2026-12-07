import LeanVerify.Security
namespace LeanVerify
theorem thalamus_relay_multiplexer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : thalamus_relay_multiplexerMint st amt val = some st') :
    st'.totalSupply <= thalamus_relay_multiplexerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold thalamus_relay_multiplexerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem thalamus_relay_multiplexer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : thalamus_relay_multiplexerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold thalamus_relay_multiplexerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
