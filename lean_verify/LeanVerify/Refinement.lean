import LeanVerify.Correctness
namespace LeanVerify
def airxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (airxMint airxInit 2 (2 * airxUnitCostWei)).isSome = true := by decide
example : airxMint { airxInit with locked := 2 } 1 airxUnitCostWei = none := by decide
example : airxAcceptOwner airxInit 0 = none := by decide
end LeanVerify
