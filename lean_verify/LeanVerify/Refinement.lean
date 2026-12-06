import LeanVerify.Correctness
namespace LeanVerify
def terminators_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (terminators_aiMint terminators_aiInit 2 (2 * terminators_aiUnitCostWei)).isSome = true := by decide
example : terminators_aiMint { terminators_aiInit with locked := 2 } 1 terminators_aiUnitCostWei = none := by decide
example : terminators_aiAcceptOwner terminators_aiInit 0 = none := by decide
end LeanVerify
