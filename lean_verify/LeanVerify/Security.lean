import LeanVerify.Invariants
namespace LeanVerify
theorem sover_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : soverMint st amt val = none := by
  simp [soverMint, hLock]

theorem sover_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * soverUnitCostWei) : soverMint st amt val = none := by
  unfold soverMint
  simp [Nat.not_le_of_lt hUnder]

theorem sover_zero_owner_rejected (st : ContractState) :
    soverAcceptOwner st 0 = none := by
  simp [soverAcceptOwner]
end LeanVerify
