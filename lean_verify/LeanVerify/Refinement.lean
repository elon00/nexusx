import LeanVerify.Correctness
namespace LeanVerify
def nexusxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nexusxMint nexusxInit 2 (2 * nexusxUnitCostWei)).isSome = true := by decide
example : nexusxMint { nexusxInit with locked := 2 } 1 nexusxUnitCostWei = none := by decide
example : nexusxAcceptOwner nexusxInit 0 = none := by decide
end LeanVerify
