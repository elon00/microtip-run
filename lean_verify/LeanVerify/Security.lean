import LeanVerify.Invariants
namespace LeanVerify
theorem microtip_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : microtip_runMint st amt val = none := by
  simp [microtip_runMint, hLock]

theorem microtip_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * microtip_runUnitCostWei) : microtip_runMint st amt val = none := by
  unfold microtip_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem microtip_run_zero_owner_rejected (st : ContractState) :
    microtip_runAcceptOwner st 0 = none := by
  simp [microtip_runAcceptOwner]
end LeanVerify
