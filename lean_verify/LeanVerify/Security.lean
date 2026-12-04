import LeanVerify.Invariants
namespace LeanVerify
theorem dial_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dialMint st amt val = none := by
  simp [dialMint, hLock]

theorem dial_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dialUnitCostWei) : dialMint st amt val = none := by
  unfold dialMint
  simp [Nat.not_le_of_lt hUnder]

theorem dial_zero_owner_rejected (st : ContractState) :
    dialAcceptOwner st 0 = none := by
  simp [dialAcceptOwner]
end LeanVerify
