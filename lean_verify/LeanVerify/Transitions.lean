import LeanVerify.State
namespace LeanVerify
def james_webb_spectral_calibMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * james_webb_spectral_calibUnitCostWei then none
  else if st.totalSupply + amount > james_webb_spectral_calibMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def james_webb_spectral_calibAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
