-- Grounded in patrol (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def patrolUnitCostWei : Nat := 1
def patrolMaxCap : Nat := 10000
def patrolDecimals : Nat := 9
inductive PatrolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
