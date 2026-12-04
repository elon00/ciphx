import LeanVerify.Correctness
namespace LeanVerify
def ciphxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ciphxMint ciphxInit 2 (2 * ciphxUnitCostWei)).isSome = true := by decide
example : ciphxMint { ciphxInit with locked := 2 } 1 ciphxUnitCostWei = none := by decide
example : ciphxAcceptOwner ciphxInit 0 = none := by decide
end LeanVerify
