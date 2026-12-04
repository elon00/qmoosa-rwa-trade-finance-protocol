import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_rwa_trade_finance_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_rwa_trade_finance_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
