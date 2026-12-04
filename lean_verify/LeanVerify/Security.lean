import LeanVerify.Invariants
namespace LeanVerify
theorem prismx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : prismxMint st amt val = none := by
  simp [prismxMint, hLock]

theorem prismx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * prismxUnitCostWei) : prismxMint st amt val = none := by
  unfold prismxMint
  simp [Nat.not_le_of_lt hUnder]

theorem prismx_zero_owner_rejected (st : ContractState) :
    prismxAcceptOwner st 0 = none := by
  simp [prismxAcceptOwner]
end LeanVerify
