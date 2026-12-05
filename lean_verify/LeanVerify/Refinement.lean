import LeanVerify.Correctness
namespace LeanVerify
def intentx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (intentx_runMint intentx_runInit 2 (2 * intentx_runUnitCostWei)).isSome = true := by decide
example : intentx_runMint { intentx_runInit with locked := 2 } 1 intentx_runUnitCostWei = none := by decide
example : intentx_runAcceptOwner intentx_runInit 0 = none := by decide
end LeanVerify
