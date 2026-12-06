-- Grounded in terminators-ai (contracts/CyberdyneDefenseCore.sol, src/main.rs, src/terminator_defense_service.py, tests/reality_check_harness.py)
namespace LeanVerify
def terminators_aiUnitCostWei : Nat := 100000
def terminators_aiMaxCap : Nat := 10000
def terminators_aiDecimals : Nat := 9
inductive TerminatorsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
