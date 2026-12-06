import LeanVerify.Correctness
namespace LeanVerify
def spacetime_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spacetime_gateMint spacetime_gateInit 2 (2 * spacetime_gateUnitCostWei)).isSome = true := by decide
example : spacetime_gateMint { spacetime_gateInit with locked := 2 } 1 spacetime_gateUnitCostWei = none := by decide
example : spacetime_gateAcceptOwner spacetime_gateInit 0 = none := by decide
end LeanVerify
