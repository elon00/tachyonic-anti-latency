import LeanVerify.Correctness
namespace LeanVerify
def tachyonic_anti_latencyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tachyonic_anti_latencyMint tachyonic_anti_latencyInit 2 (2 * tachyonic_anti_latencyUnitCostWei)).isSome = true := by decide
example : tachyonic_anti_latencyMint { tachyonic_anti_latencyInit with locked := 2 } 1 tachyonic_anti_latencyUnitCostWei = none := by decide
example : tachyonic_anti_latencyAcceptOwner tachyonic_anti_latencyInit 0 = none := by decide
end LeanVerify
