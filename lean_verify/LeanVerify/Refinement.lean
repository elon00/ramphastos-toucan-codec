import LeanVerify.Correctness
namespace LeanVerify
def ramphastos_toucan_codecInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ramphastos_toucan_codecMint ramphastos_toucan_codecInit 2 (2 * ramphastos_toucan_codecUnitCostWei)).isSome = true := by decide
example : ramphastos_toucan_codecMint { ramphastos_toucan_codecInit with locked := 2 } 1 ramphastos_toucan_codecUnitCostWei = none := by decide
example : ramphastos_toucan_codecAcceptOwner ramphastos_toucan_codecInit 0 = none := by decide
end LeanVerify
