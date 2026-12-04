import LeanVerify.Correctness
namespace LeanVerify
def patrolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (patrolMint patrolInit 2 (2 * patrolUnitCostWei)).isSome = true := by decide
example : patrolMint { patrolInit with locked := 2 } 1 patrolUnitCostWei = none := by decide
example : patrolAcceptOwner patrolInit 0 = none := by decide
end LeanVerify
