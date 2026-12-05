import LeanVerify.Invariants
namespace LeanVerify
theorem chandel_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chandel_aiMint st amt val = none := by
  simp [chandel_aiMint, hLock]

theorem chandel_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chandel_aiUnitCostWei) : chandel_aiMint st amt val = none := by
  unfold chandel_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem chandel_ai_zero_owner_rejected (st : ContractState) :
    chandel_aiAcceptOwner st 0 = none := by
  simp [chandel_aiAcceptOwner]
end LeanVerify
