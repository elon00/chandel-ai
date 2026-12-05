import LeanVerify.Correctness
namespace LeanVerify
def chandel_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chandel_aiMint chandel_aiInit 2 (2 * chandel_aiUnitCostWei)).isSome = true := by decide
example : chandel_aiMint { chandel_aiInit with locked := 2 } 1 chandel_aiUnitCostWei = none := by decide
example : chandel_aiAcceptOwner chandel_aiInit 0 = none := by decide
end LeanVerify
