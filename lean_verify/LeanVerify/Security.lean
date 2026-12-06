import LeanVerify.Invariants
namespace LeanVerify
theorem zkbridge_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkbridge_lensMint st amt val = none := by
  simp [zkbridge_lensMint, hLock]

theorem zkbridge_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkbridge_lensUnitCostWei) : zkbridge_lensMint st amt val = none := by
  unfold zkbridge_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkbridge_lens_zero_owner_rejected (st : ContractState) :
    zkbridge_lensAcceptOwner st 0 = none := by
  simp [zkbridge_lensAcceptOwner]
end LeanVerify
