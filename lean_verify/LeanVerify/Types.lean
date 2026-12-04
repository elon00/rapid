-- Grounded in rapid (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rapidUnitCostWei : Nat := 1
def rapidMaxCap : Nat := 10000
def rapidDecimals : Nat := 9
inductive RapidErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
