-- Grounded in feram (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def feramUnitCostWei : Nat := 1
def feramMaxCap : Nat := 10000
def feramDecimals : Nat := 9
inductive FeramErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
