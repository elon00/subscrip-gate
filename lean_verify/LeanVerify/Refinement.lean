import LeanVerify.Correctness
namespace LeanVerify
def subscrip_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (subscrip_gateMint subscrip_gateInit 2 (2 * subscrip_gateUnitCostWei)).isSome = true := by decide
example : subscrip_gateMint { subscrip_gateInit with locked := 2 } 1 subscrip_gateUnitCostWei = none := by decide
example : subscrip_gateAcceptOwner subscrip_gateInit 0 = none := by decide
end LeanVerify
