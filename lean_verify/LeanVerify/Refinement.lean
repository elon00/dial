import LeanVerify.Correctness
namespace LeanVerify
def dialInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dialMint dialInit 2 (2 * dialUnitCostWei)).isSome = true := by decide
example : dialMint { dialInit with locked := 2 } 1 dialUnitCostWei = none := by decide
example : dialAcceptOwner dialInit 0 = none := by decide
end LeanVerify
