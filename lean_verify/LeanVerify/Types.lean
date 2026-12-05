-- Grounded in chandel-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def chandel_aiUnitCostWei : Nat := 1
def chandel_aiMaxCap : Nat := 10000
def chandel_aiDecimals : Nat := 9
inductive ChandelAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
