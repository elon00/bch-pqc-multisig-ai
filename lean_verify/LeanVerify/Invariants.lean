import LeanVerify.Transitions
namespace LeanVerify
def bch_pqc_multisig_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_pqc_multisig_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
