import LeanVerify.Correctness
namespace LeanVerify
def microtip_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (microtip_runMint microtip_runInit 2 (2 * microtip_runUnitCostWei)).isSome = true := by decide
example : microtip_runMint { microtip_runInit with locked := 2 } 1 microtip_runUnitCostWei = none := by decide
example : microtip_runAcceptOwner microtip_runInit 0 = none := by decide
end LeanVerify
