-- Grounded in dial (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dialUnitCostWei : Nat := 1
def dialMaxCap : Nat := 10000
def dialDecimals : Nat := 9
inductive DialErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
