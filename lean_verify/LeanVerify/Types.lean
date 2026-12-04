-- Grounded in trux (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def truxUnitCostWei : Nat := 1
def truxMaxCap : Nat := 10000
def truxDecimals : Nat := 9
inductive TruxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
