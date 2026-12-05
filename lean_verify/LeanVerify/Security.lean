import LeanVerify.Invariants
namespace LeanVerify
theorem antonie_van_leeuwenhoek_ai_curve_price_nonzero (supply : Nat) :
    antonie_van_leeuwenhoek_aiCurvePrice supply > 0 := by
  unfold antonie_van_leeuwenhoek_aiCurvePrice antonie_van_leeuwenhoek_aiInitialPrice
  omega

theorem antonie_van_leeuwenhoek_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : antonie_van_leeuwenhoek_aiDisburse st caller amt = none := by
  simp [antonie_van_leeuwenhoek_aiDisburse, hAuth]

theorem antonie_van_leeuwenhoek_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : antonie_van_leeuwenhoek_aiDisburse st caller amt = none := by
  unfold antonie_van_leeuwenhoek_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
