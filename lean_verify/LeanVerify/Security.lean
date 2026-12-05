import LeanVerify.Invariants
namespace LeanVerify
theorem futarch_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : futarch_lensMint st amt val = none := by
  simp [futarch_lensMint, hLock]

theorem futarch_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * futarch_lensUnitCostWei) : futarch_lensMint st amt val = none := by
  unfold futarch_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem futarch_lens_zero_owner_rejected (st : ContractState) :
    futarch_lensAcceptOwner st 0 = none := by
  simp [futarch_lensAcceptOwner]
end LeanVerify
