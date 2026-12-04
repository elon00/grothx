import LeanVerify.Invariants
namespace LeanVerify
theorem grothx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : grothxMint st amt val = none := by
  simp [grothxMint, hLock]

theorem grothx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * grothxUnitCostWei) : grothxMint st amt val = none := by
  unfold grothxMint
  simp [Nat.not_le_of_lt hUnder]

theorem grothx_zero_owner_rejected (st : ContractState) :
    grothxAcceptOwner st 0 = none := by
  simp [grothxAcceptOwner]
end LeanVerify
