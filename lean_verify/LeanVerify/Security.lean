import LeanVerify.Invariants
namespace LeanVerify
theorem bch_pqc_multisig_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_pqc_multisig_aiMint st amt val = none := by
  simp [bch_pqc_multisig_aiMint, hLock]

theorem bch_pqc_multisig_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_pqc_multisig_aiUnitCostWei) : bch_pqc_multisig_aiMint st amt val = none := by
  unfold bch_pqc_multisig_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_pqc_multisig_ai_zero_owner_rejected (st : ContractState) :
    bch_pqc_multisig_aiAcceptOwner st 0 = none := by
  simp [bch_pqc_multisig_aiAcceptOwner]
end LeanVerify
