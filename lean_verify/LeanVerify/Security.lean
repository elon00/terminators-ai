import LeanVerify.Invariants
namespace LeanVerify
theorem terminators_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : terminators_aiMint st amt val = none := by
  simp [terminators_aiMint, hLock]

theorem terminators_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * terminators_aiUnitCostWei) : terminators_aiMint st amt val = none := by
  unfold terminators_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem terminators_ai_zero_owner_rejected (st : ContractState) :
    terminators_aiAcceptOwner st 0 = none := by
  simp [terminators_aiAcceptOwner]
end LeanVerify
