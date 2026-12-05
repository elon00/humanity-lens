import LeanVerify.Correctness
namespace LeanVerify
def humanity_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (humanity_lensMint humanity_lensInit 2 (2 * humanity_lensUnitCostWei)).isSome = true := by decide
example : humanity_lensMint { humanity_lensInit with locked := 2 } 1 humanity_lensUnitCostWei = none := by decide
example : humanity_lensAcceptOwner humanity_lensInit 0 = none := by decide
end LeanVerify
