import LeanVerify.State
namespace LeanVerify
def thalamus_relay_multiplexerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * thalamus_relay_multiplexerUnitCostWei then none
  else if st.totalSupply + amount > thalamus_relay_multiplexerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def thalamus_relay_multiplexerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
