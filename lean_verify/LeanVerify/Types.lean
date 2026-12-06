-- Grounded in mythrilx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mythrilx_lensUnitCostWei : Nat := 100000
def mythrilx_lensMaxCap : Nat := 10000
def mythrilx_lensDecimals : Nat := 18
inductive MythrilxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
