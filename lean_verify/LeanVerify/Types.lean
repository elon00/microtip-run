-- Grounded in microtip-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def microtip_runUnitCostWei : Nat := 100000
def microtip_runMaxCap : Nat := 10000
def microtip_runDecimals : Nat := 18
inductive MicrotipRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
