import LeanVerify.Invariants
namespace LeanVerify
theorem mythrilx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mythrilx_lensMint st amt val = none := by
  simp [mythrilx_lensMint, hLock]

theorem mythrilx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mythrilx_lensUnitCostWei) : mythrilx_lensMint st amt val = none := by
  unfold mythrilx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem mythrilx_lens_zero_owner_rejected (st : ContractState) :
    mythrilx_lensAcceptOwner st 0 = none := by
  simp [mythrilx_lensAcceptOwner]
end LeanVerify
