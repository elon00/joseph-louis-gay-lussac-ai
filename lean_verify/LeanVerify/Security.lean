import LeanVerify.Invariants
namespace LeanVerify
theorem joseph_louis_gay_lussac_ai_curve_price_nonzero (supply : Nat) :
    joseph_louis_gay_lussac_aiCurvePrice supply > 0 := by
  unfold joseph_louis_gay_lussac_aiCurvePrice joseph_louis_gay_lussac_aiInitialPrice
  omega

theorem joseph_louis_gay_lussac_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : joseph_louis_gay_lussac_aiDisburse st caller amt = none := by
  simp [joseph_louis_gay_lussac_aiDisburse, hAuth]

theorem joseph_louis_gay_lussac_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : joseph_louis_gay_lussac_aiDisburse st caller amt = none := by
  unfold joseph_louis_gay_lussac_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
