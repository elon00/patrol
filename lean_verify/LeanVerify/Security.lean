import LeanVerify.Invariants
namespace LeanVerify
theorem patrol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : patrolMint st amt val = none := by
  simp [patrolMint, hLock]

theorem patrol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * patrolUnitCostWei) : patrolMint st amt val = none := by
  unfold patrolMint
  simp [Nat.not_le_of_lt hUnder]

theorem patrol_zero_owner_rejected (st : ContractState) :
    patrolAcceptOwner st 0 = none := by
  simp [patrolAcceptOwner]
end LeanVerify
