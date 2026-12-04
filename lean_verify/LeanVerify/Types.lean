-- Grounded in ntrux (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ntruxUnitCostWei : Nat := 1
def ntruxMaxCap : Nat := 10000
def ntruxDecimals : Nat := 9
inductive NtruxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
