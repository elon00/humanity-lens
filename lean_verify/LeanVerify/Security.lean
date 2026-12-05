import LeanVerify.Invariants
namespace LeanVerify
theorem humanity_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : humanity_lensMint st amt val = none := by
  simp [humanity_lensMint, hLock]

theorem humanity_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * humanity_lensUnitCostWei) : humanity_lensMint st amt val = none := by
  unfold humanity_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem humanity_lens_zero_owner_rejected (st : ContractState) :
    humanity_lensAcceptOwner st 0 = none := by
  simp [humanity_lensAcceptOwner]
end LeanVerify
