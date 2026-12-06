import LeanVerify.Invariants
namespace LeanVerify
theorem johannes_kepler_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : johannes_kepler_aiMint st amt val = none := by
  simp [johannes_kepler_aiMint, hLock]

theorem johannes_kepler_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * johannes_kepler_aiUnitCostWei) : johannes_kepler_aiMint st amt val = none := by
  unfold johannes_kepler_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem johannes_kepler_ai_zero_owner_rejected (st : ContractState) :
    johannes_kepler_aiAcceptOwner st 0 = none := by
  simp [johannes_kepler_aiAcceptOwner]
end LeanVerify
