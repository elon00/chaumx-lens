import LeanVerify.Correctness
namespace LeanVerify
def chaumx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chaumx_lensMint chaumx_lensInit 2 (2 * chaumx_lensUnitCostWei)).isSome = true := by decide
example : chaumx_lensMint { chaumx_lensInit with locked := 2 } 1 chaumx_lensUnitCostWei = none := by decide
example : chaumx_lensAcceptOwner chaumx_lensInit 0 = none := by decide
end LeanVerify
