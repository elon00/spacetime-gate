-- Grounded in spacetime-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spacetime_gateUnitCostWei : Nat := 100000
def spacetime_gateMaxCap : Nat := 10000
def spacetime_gateDecimals : Nat := 18
inductive SpacetimeGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
