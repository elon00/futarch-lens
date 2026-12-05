-- Grounded in futarch-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def futarch_lensUnitCostWei : Nat := 100000
def futarch_lensMaxCap : Nat := 10000
def futarch_lensDecimals : Nat := 18
inductive FutarchLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
