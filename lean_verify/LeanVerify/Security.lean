import LeanVerify.Invariants
namespace LeanVerify
theorem trux_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : truxMint st amt val = none := by
  simp [truxMint, hLock]

theorem trux_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * truxUnitCostWei) : truxMint st amt val = none := by
  unfold truxMint
  simp [Nat.not_le_of_lt hUnder]

theorem trux_zero_owner_rejected (st : ContractState) :
    truxAcceptOwner st 0 = none := by
  simp [truxAcceptOwner]
end LeanVerify
