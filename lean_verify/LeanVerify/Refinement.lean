import LeanVerify.Correctness
namespace LeanVerify
def rapidInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rapidMint rapidInit 2 (2 * rapidUnitCostWei)).isSome = true := by decide
example : rapidMint { rapidInit with locked := 2 } 1 rapidUnitCostWei = none := by decide
example : rapidAcceptOwner rapidInit 0 = none := by decide
end LeanVerify
