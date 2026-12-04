-- Grounded in prismx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def prismxUnitCostWei : Nat := 1
def prismxMaxCap : Nat := 10000
def prismxDecimals : Nat := 9
inductive PrismxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
