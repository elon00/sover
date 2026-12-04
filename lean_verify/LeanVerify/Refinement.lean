import LeanVerify.Correctness
namespace LeanVerify
def soverInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (soverMint soverInit 2 (2 * soverUnitCostWei)).isSome = true := by decide
example : soverMint { soverInit with locked := 2 } 1 soverUnitCostWei = none := by decide
example : soverAcceptOwner soverInit 0 = none := by decide
end LeanVerify
