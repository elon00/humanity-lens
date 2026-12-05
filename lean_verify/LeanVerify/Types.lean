-- Grounded in humanity-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def humanity_lensUnitCostWei : Nat := 100000
def humanity_lensMaxCap : Nat := 10000
def humanity_lensDecimals : Nat := 18
inductive HumanityLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
