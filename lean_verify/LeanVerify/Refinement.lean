import LeanVerify.Correctness
namespace LeanVerify
def grothxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (grothxMint grothxInit 2 (2 * grothxUnitCostWei)).isSome = true := by decide
example : grothxMint { grothxInit with locked := 2 } 1 grothxUnitCostWei = none := by decide
example : grothxAcceptOwner grothxInit 0 = none := by decide
end LeanVerify
