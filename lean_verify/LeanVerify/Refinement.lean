import LeanVerify.Correctness
namespace LeanVerify
def futarch_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (futarch_lensMint futarch_lensInit 2 (2 * futarch_lensUnitCostWei)).isSome = true := by decide
example : futarch_lensMint { futarch_lensInit with locked := 2 } 1 futarch_lensUnitCostWei = none := by decide
example : futarch_lensAcceptOwner futarch_lensInit 0 = none := by decide
end LeanVerify
