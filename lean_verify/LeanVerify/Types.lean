-- Grounded in ross-anderson-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ross_anderson_aiUnitCostWei : Nat := 1
def ross_anderson_aiMaxCap : Nat := 10000
def ross_anderson_aiDecimals : Nat := 9
inductive RossAndersonAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
