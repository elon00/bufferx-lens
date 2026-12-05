import LeanVerify.Invariants
namespace LeanVerify
theorem bufferx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bufferx_lensMint st amt val = none := by
  simp [bufferx_lensMint, hLock]

theorem bufferx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bufferx_lensUnitCostWei) : bufferx_lensMint st amt val = none := by
  unfold bufferx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem bufferx_lens_zero_owner_rejected (st : ContractState) :
    bufferx_lensAcceptOwner st 0 = none := by
  simp [bufferx_lensAcceptOwner]
end LeanVerify
