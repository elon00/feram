import LeanVerify.Correctness
namespace LeanVerify
def feramInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (feramMint feramInit 2 (2 * feramUnitCostWei)).isSome = true := by decide
example : feramMint { feramInit with locked := 2 } 1 feramUnitCostWei = none := by decide
example : feramAcceptOwner feramInit 0 = none := by decide
end LeanVerify
