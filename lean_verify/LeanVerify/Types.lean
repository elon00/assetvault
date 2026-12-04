-- Grounded in assetvault (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assetvaultUnitCostWei : Nat := 100000
def assetvaultMaxCap : Nat := 10000
def assetvaultDecimals : Nat := 18
inductive AssetvaultErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
