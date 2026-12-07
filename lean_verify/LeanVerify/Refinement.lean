import LeanVerify.Correctness
namespace LeanVerify
def thalamus_relay_multiplexerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thalamus_relay_multiplexerMint thalamus_relay_multiplexerInit 2 (2 * thalamus_relay_multiplexerUnitCostWei)).isSome = true := by decide
example : thalamus_relay_multiplexerMint { thalamus_relay_multiplexerInit with locked := 2 } 1 thalamus_relay_multiplexerUnitCostWei = none := by decide
example : thalamus_relay_multiplexerAcceptOwner thalamus_relay_multiplexerInit 0 = none := by decide
end LeanVerify
