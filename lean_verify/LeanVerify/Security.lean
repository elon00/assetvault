import LeanVerify.Invariants
namespace LeanVerify
theorem assetvault_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assetvaultMint st amt val = none := by
  simp [assetvaultMint, hLock]

theorem assetvault_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assetvaultUnitCostWei) : assetvaultMint st amt val = none := by
  unfold assetvaultMint
  simp [Nat.not_le_of_lt hUnder]

theorem assetvault_zero_owner_rejected (st : ContractState) :
    assetvaultAcceptOwner st 0 = none := by
  simp [assetvaultAcceptOwner]
end LeanVerify
