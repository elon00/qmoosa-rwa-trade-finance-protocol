import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_rwa_trade_finance_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_rwa_trade_finance_protocolMint st amt val = none := by
  simp [qmoosa_rwa_trade_finance_protocolMint, hLock]

theorem qmoosa_rwa_trade_finance_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_rwa_trade_finance_protocolUnitCostWei) : qmoosa_rwa_trade_finance_protocolMint st amt val = none := by
  unfold qmoosa_rwa_trade_finance_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_rwa_trade_finance_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_rwa_trade_finance_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_rwa_trade_finance_protocolAcceptOwner]
end LeanVerify
