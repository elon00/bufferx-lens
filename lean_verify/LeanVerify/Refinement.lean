import LeanVerify.Correctness
namespace LeanVerify
def bufferx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bufferx_lensMint bufferx_lensInit 2 (2 * bufferx_lensUnitCostWei)).isSome = true := by decide
example : bufferx_lensMint { bufferx_lensInit with locked := 2 } 1 bufferx_lensUnitCostWei = none := by decide
example : bufferx_lensAcceptOwner bufferx_lensInit 0 = none := by decide
end LeanVerify
