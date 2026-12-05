-- Grounded in lexicon-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lexicon_lensUnitCostWei : Nat := 100000
def lexicon_lensMaxCap : Nat := 10000
def lexicon_lensDecimals : Nat := 18
inductive LexiconLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
