import LeanVerify.Correctness
namespace LeanVerify
def prismxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (prismxMint prismxInit 2 (2 * prismxUnitCostWei)).isSome = true := by decide
example : prismxMint { prismxInit with locked := 2 } 1 prismxUnitCostWei = none := by decide
example : prismxAcceptOwner prismxInit 0 = none := by decide
end LeanVerify
