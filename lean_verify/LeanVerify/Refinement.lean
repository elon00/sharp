import LeanVerify.Correctness
namespace LeanVerify
def sharpInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sharpMint sharpInit 2 (2 * sharpUnitCostWei)).isSome = true := by decide
example : sharpMint { sharpInit with locked := 2 } 1 sharpUnitCostWei = none := by decide
example : sharpAcceptOwner sharpInit 0 = none := by decide
end LeanVerify
