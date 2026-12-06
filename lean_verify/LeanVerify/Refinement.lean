import LeanVerify.Correctness
namespace LeanVerify
def ross_anderson_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ross_anderson_aiMint ross_anderson_aiInit 2 (2 * ross_anderson_aiUnitCostWei)).isSome = true := by decide
example : ross_anderson_aiMint { ross_anderson_aiInit with locked := 2 } 1 ross_anderson_aiUnitCostWei = none := by decide
example : ross_anderson_aiAcceptOwner ross_anderson_aiInit 0 = none := by decide
end LeanVerify
