import LeanVerify.Invariants
namespace LeanVerify
theorem nexusx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nexusxMint st amt val = none := by
  simp [nexusxMint, hLock]

theorem nexusx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nexusxUnitCostWei) : nexusxMint st amt val = none := by
  unfold nexusxMint
  simp [Nat.not_le_of_lt hUnder]

theorem nexusx_zero_owner_rejected (st : ContractState) :
    nexusxAcceptOwner st 0 = none := by
  simp [nexusxAcceptOwner]
end LeanVerify
