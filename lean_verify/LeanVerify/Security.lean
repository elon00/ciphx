import LeanVerify.Invariants
namespace LeanVerify
theorem ciphx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ciphxMint st amt val = none := by
  simp [ciphxMint, hLock]

theorem ciphx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ciphxUnitCostWei) : ciphxMint st amt val = none := by
  unfold ciphxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ciphx_zero_owner_rejected (st : ContractState) :
    ciphxAcceptOwner st 0 = none := by
  simp [ciphxAcceptOwner]
end LeanVerify
