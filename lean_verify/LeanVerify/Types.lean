-- Grounded in elox-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def elox_gateUnitCostWei : Nat := 100000
def elox_gateMaxCap : Nat := 10000
def elox_gateDecimals : Nat := 18
inductive EloxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
