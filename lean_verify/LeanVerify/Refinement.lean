import LeanVerify.Correctness
namespace LeanVerify
def voltax_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voltax_lensMint voltax_lensInit 2 (2 * voltax_lensUnitCostWei)).isSome = true := by decide
example : voltax_lensMint { voltax_lensInit with locked := 2 } 1 voltax_lensUnitCostWei = none := by decide
example : voltax_lensAcceptOwner voltax_lensInit 0 = none := by decide
end LeanVerify
