import LeanVerify.Correctness
namespace LeanVerify
def zkbridge_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkbridge_lensMint zkbridge_lensInit 2 (2 * zkbridge_lensUnitCostWei)).isSome = true := by decide
example : zkbridge_lensMint { zkbridge_lensInit with locked := 2 } 1 zkbridge_lensUnitCostWei = none := by decide
example : zkbridge_lensAcceptOwner zkbridge_lensInit 0 = none := by decide
end LeanVerify
