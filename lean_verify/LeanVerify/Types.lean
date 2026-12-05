-- Grounded in intentx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def intentx_runUnitCostWei : Nat := 100000
def intentx_runMaxCap : Nat := 10000
def intentx_runDecimals : Nat := 18
inductive IntentxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
