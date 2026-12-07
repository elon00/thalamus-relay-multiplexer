import LeanVerify.Invariants
namespace LeanVerify
theorem thalamus_relay_multiplexer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thalamus_relay_multiplexerMint st amt val = none := by
  simp [thalamus_relay_multiplexerMint, hLock]

theorem thalamus_relay_multiplexer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thalamus_relay_multiplexerUnitCostWei) : thalamus_relay_multiplexerMint st amt val = none := by
  unfold thalamus_relay_multiplexerMint
  simp [Nat.not_le_of_lt hUnder]

theorem thalamus_relay_multiplexer_zero_owner_rejected (st : ContractState) :
    thalamus_relay_multiplexerAcceptOwner st 0 = none := by
  simp [thalamus_relay_multiplexerAcceptOwner]
end LeanVerify
