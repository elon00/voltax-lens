-- Grounded in voltax-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voltax_lensUnitCostWei : Nat := 100000
def voltax_lensMaxCap : Nat := 10000
def voltax_lensDecimals : Nat := 18
inductive VoltaxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
