import LeanVerify.Invariants
namespace LeanVerify
theorem ross_anderson_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ross_anderson_aiMint st amt val = none := by
  simp [ross_anderson_aiMint, hLock]

theorem ross_anderson_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ross_anderson_aiUnitCostWei) : ross_anderson_aiMint st amt val = none := by
  unfold ross_anderson_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ross_anderson_ai_zero_owner_rejected (st : ContractState) :
    ross_anderson_aiAcceptOwner st 0 = none := by
  simp [ross_anderson_aiAcceptOwner]
end LeanVerify
