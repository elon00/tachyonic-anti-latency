import LeanVerify.Invariants
namespace LeanVerify
theorem tachyonic_anti_latency_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tachyonic_anti_latencyMint st amt val = none := by
  simp [tachyonic_anti_latencyMint, hLock]

theorem tachyonic_anti_latency_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tachyonic_anti_latencyUnitCostWei) : tachyonic_anti_latencyMint st amt val = none := by
  unfold tachyonic_anti_latencyMint
  simp [Nat.not_le_of_lt hUnder]

theorem tachyonic_anti_latency_zero_owner_rejected (st : ContractState) :
    tachyonic_anti_latencyAcceptOwner st 0 = none := by
  simp [tachyonic_anti_latencyAcceptOwner]
end LeanVerify
