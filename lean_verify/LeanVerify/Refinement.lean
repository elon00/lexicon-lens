import LeanVerify.Correctness
namespace LeanVerify
def lexicon_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lexicon_lensMint lexicon_lensInit 2 (2 * lexicon_lensUnitCostWei)).isSome = true := by decide
example : lexicon_lensMint { lexicon_lensInit with locked := 2 } 1 lexicon_lensUnitCostWei = none := by decide
example : lexicon_lensAcceptOwner lexicon_lensInit 0 = none := by decide
end LeanVerify
