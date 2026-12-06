-- Grounded in thalamus-relay-multiplexer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thalamus_relay_multiplexerUnitCostWei : Nat := 100000
def thalamus_relay_multiplexerMaxCap : Nat := 10000
def thalamus_relay_multiplexerDecimals : Nat := 18
inductive ThalamusRelayMultiplexerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
