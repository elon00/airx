import LeanVerify.Invariants
namespace LeanVerify
theorem airx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : airxMint st amt val = none := by
  simp [airxMint, hLock]

theorem airx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * airxUnitCostWei) : airxMint st amt val = none := by
  unfold airxMint
  simp [Nat.not_le_of_lt hUnder]

theorem airx_zero_owner_rejected (st : ContractState) :
    airxAcceptOwner st 0 = none := by
  simp [airxAcceptOwner]
end LeanVerify
