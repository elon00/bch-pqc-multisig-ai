import LeanVerify.Correctness
namespace LeanVerify
def bch_pqc_multisig_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_pqc_multisig_aiMint bch_pqc_multisig_aiInit 2 (2 * bch_pqc_multisig_aiUnitCostWei)).isSome = true := by decide
example : bch_pqc_multisig_aiMint { bch_pqc_multisig_aiInit with locked := 2 } 1 bch_pqc_multisig_aiUnitCostWei = none := by decide
example : bch_pqc_multisig_aiAcceptOwner bch_pqc_multisig_aiInit 0 = none := by decide
end LeanVerify
