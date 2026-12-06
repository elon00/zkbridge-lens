-- Grounded in zkbridge-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkbridge_lensUnitCostWei : Nat := 100000
def zkbridge_lensMaxCap : Nat := 10000
def zkbridge_lensDecimals : Nat := 18
inductive ZkbridgeLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
