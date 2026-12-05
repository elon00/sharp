import LeanVerify.Invariants
namespace LeanVerify
theorem sharp_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sharpMint st amt val = none := by
  simp [sharpMint, hLock]

theorem sharp_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sharpUnitCostWei) : sharpMint st amt val = none := by
  unfold sharpMint
  simp [Nat.not_le_of_lt hUnder]

theorem sharp_zero_owner_rejected (st : ContractState) :
    sharpAcceptOwner st 0 = none := by
  simp [sharpAcceptOwner]
end LeanVerify
