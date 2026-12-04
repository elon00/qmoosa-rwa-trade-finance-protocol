-- Grounded in qmoosa-rwa-trade-finance-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_rwa_trade_finance_protocolUnitCostWei : Nat := 100000
def qmoosa_rwa_trade_finance_protocolMaxCap : Nat := 10000
def qmoosa_rwa_trade_finance_protocolDecimals : Nat := 18
inductive QmoosaRwaTradeFinanceProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
