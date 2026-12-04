import LeanVerify.Invariants
namespace LeanVerify
theorem rapid_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rapidMint st amt val = none := by
  simp [rapidMint, hLock]

theorem rapid_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rapidUnitCostWei) : rapidMint st amt val = none := by
  unfold rapidMint
  simp [Nat.not_le_of_lt hUnder]

theorem rapid_zero_owner_rejected (st : ContractState) :
    rapidAcceptOwner st 0 = none := by
  simp [rapidAcceptOwner]
end LeanVerify
