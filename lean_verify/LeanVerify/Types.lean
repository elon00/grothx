-- Grounded in grothx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def grothxUnitCostWei : Nat := 100000
def grothxMaxCap : Nat := 10000
def grothxDecimals : Nat := 18
inductive GrothxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
