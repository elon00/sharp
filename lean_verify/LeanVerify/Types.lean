-- Grounded in sharp (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sharpUnitCostWei : Nat := 1
def sharpMaxCap : Nat := 10000
def sharpDecimals : Nat := 9
inductive SharpErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
