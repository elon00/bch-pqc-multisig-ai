-- Grounded in bch-pqc-multisig-ai (contracts/BCHPQCProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_pqc_multisig_aiUnitCostWei : Nat := 100000
def bch_pqc_multisig_aiMaxCap : Nat := 10000
def bch_pqc_multisig_aiDecimals : Nat := 9
inductive BchPqcMultisigAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
