import LeanVerify.Invariants
namespace LeanVerify
theorem feram_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : feramMint st amt val = none := by
  simp [feramMint, hLock]

theorem feram_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * feramUnitCostWei) : feramMint st amt val = none := by
  unfold feramMint
  simp [Nat.not_le_of_lt hUnder]

theorem feram_zero_owner_rejected (st : ContractState) :
    feramAcceptOwner st 0 = none := by
  simp [feramAcceptOwner]
end LeanVerify
