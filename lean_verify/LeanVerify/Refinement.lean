import LeanVerify.Correctness
namespace LeanVerify
def elox_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elox_gateMint elox_gateInit 2 (2 * elox_gateUnitCostWei)).isSome = true := by decide
example : elox_gateMint { elox_gateInit with locked := 2 } 1 elox_gateUnitCostWei = none := by decide
example : elox_gateAcceptOwner elox_gateInit 0 = none := by decide
end LeanVerify
