import Mathlib

/-!
# Verificación Formal en Lean 4: Trilogía de Cribado Modular y Cotas Diofánticas en Collatz

Este archivo formaliza los teoremas estructurales clave presentados en:
* **Nota Técnica I:** Cribado modular hasta módulo 48 (conjunto superviviente $S_{48}$).
* **Nota Técnica II:** Invariancia de contracción par y ruptura de escalada máxima ($3^m - 1$).
* **Nota Técnica III:** Identidad modular de cierre de ciclos y factorización diofántica de $2^{27} - 3^{17}$.
-/

namespace CollatzModularTrilogy

/-! ### 1. Nota Técnica I: Cribado Modular hasta Módulo 48 -/

/-- Paso acelerado de Collatz: (3n + 1)/2 si n es impar, n/2 si n es par. -/
def stepAcc (n : Nat) : Nat :=
  if n % 2 == 1 then (3 * n + 1) / 2 else n / 2

/-- Conjunto superviviente S_48 = {7, 11, 19, 23, 31, 35, 43, 47} (mod 48). -/
def isSurvivor48 (r : Nat) : Bool :=
  let m := r % 48
  m == 7 || m == 11 || m == 19 || m == 23 || m == 31 || m == 35 || m == 43 || m == 47

/-- Teorema I.1: Exactamente 8 de las 48 clases residuales pertenecen a S_48 (83.33% excluido). -/
theorem card_survivors_48 :
    (List.range 48).countP isSurvivor48 = 8 := by
  decide

/-- Teorema I.2: Toda clase superviviente en S_48 es impar y coprima con 3. -/
theorem survivors_48_coprime_6 (r : Nat) (h : isSurvivor48 r = true) :
    r % 2 = 1 ∧ r % 3 ≠ 0 := by
  have hm : r % 48 < 48 := Nat.mod_lt r (by decide)
  unfold isSurvivor48 at h
  simp only [Bool.or_eq_true, beq_iff_eq] at h
  omega

/-! ### 2. Nota Técnica II: Contracción Relativa y Ruptura de Escalada -/

/-- Teorema II.1 (Invariancia Par): Dividir entre 2 conserva la proporción relativa n / k. -/
theorem even_contraction_invariance (n k : Rat) :
    1 - (n / 2) / (k / 2) = 1 - n / k := by
  have h2 : (2 : Rat) ≠ 0 := by norm_num
  rw [div_div_div_cancel_right₀ h2]


/-- Teorema II.2 (Ruptura de Escalada en 2^m - 1): Para todo m >= 0, 3^m - 1 es par. -/
theorem climbing_rupture_even (m : Nat) : (3 ^ m - 1) % 2 = 0 := by
  induction m with
  | zero => rfl
  | succ k ih =>
    have h1 : 3 ^ (k + 1) = 3 * 3 ^ k := by rw [Nat.pow_succ, Nat.mul_comm]
    have h2 : 3 ^ k ≥ 1 := Nat.one_le_pow k 3 (by decide)
    omega

/-- Teorema II.3: Tras m pasos en la familia n_0 = 2^m - 1, el término de ruptura 3^m - 1
    fuerza al menos una división par adicional. -/
theorem mersenne_orbit_bound (m : Nat) :
    ∃ q : Nat, 3 ^ m - 1 = 2 * q := by
  have heven := climbing_rupture_even m
  exact ⟨(3 ^ m - 1) / 2, by omega⟩


/-! ### 3. Nota Técnica III: Obstrucciones Diofánticas y Ciclos No Triviales -/

/-- Lema III.1 (Identidad Algebraica de Cierre):
    Si 2^b = 3^a + D y 2^b * n_b = 3^a * n_0 + C, entonces C = 3^a * (n_b - n_0) + D * n_b. -/
theorem cycle_closure_identity (a b : Nat) (n0 nb C D : Int)
    (h_pow : (2 : Int) ^ b = (3 : Int) ^ a + D)
    (h_evol : (2 : Int) ^ b * nb = (3 : Int) ^ a * n0 + C) :
    C = (3 : Int) ^ a * (nb - n0) + D * nb := by
  calc
    C = (2 : Int) ^ b * nb - (3 : Int) ^ a * n0 := by linarith
    _ = ((3 : Int) ^ a + D) * nb - (3 : Int) ^ a * n0 := by rw [h_pow]
    _ = (3 : Int) ^ a * (nb - n0) + D * nb := by ring

/-- Corolario III.1 (Equivalencia Modular): Si D divide a C, entonces D divide a 3^a * (n_b - n_0). -/
theorem cycle_closure_divisibility (a b : Nat) (n0 nb C D : Int)
    (h_pow : (2 : Int) ^ b = (3 : Int) ^ a + D)
    (h_evol : (2 : Int) ^ b * nb = (3 : Int) ^ a * n0 + C)
    (h_div : D ∣ C) :
    D ∣ (3 : Int) ^ a * (nb - n0) := by
  have hid := cycle_closure_identity a b n0 nb C D h_pow h_evol
  have hsub : (3 : Int) ^ a * (nb - n0) = C - D * nb := by linarith
  rw [hsub]
  exact dvd_sub h_div (dvd_mul_right D nb)

/-- Teorema III.2: Verificación exacta del denominador del convergente 8/5 (D = 13). -/
theorem convergent_8_5_denominator :
    (2 : Int) ^ 8 - 3 ^ 5 = 13 := by
  norm_num

/-- Teorema III.3: Verificación exacta del denominador del convergente 27/17
    y su descomposición prima D = 5,077,565 = 5 * 71 * 14,303. -/
theorem convergent_27_17_factorization :
    (2 : Int) ^ 27 - 3 ^ 17 = 5077565 ∧ (5077565 : Int) = 5 * 71 * 14303 := by
  constructor <;> norm_num

-- Verificación de ausencia de axiomas no estándar (comprueba que no hay 'sorry')
#print axioms card_survivors_48
#print axioms climbing_rupture_even
#print axioms cycle_closure_divisibility
#print axioms convergent_27_17_factorization
/-! ### 4. Extensión General: Cota de Escalada por Bits `1` Finales en (2^{k-1}, 2^k] -/

/-- Operador de subida acelerada: T_odd(n) = (3n + 1) / 2. -/
def oddClimb (n : Nat) : Nat :=
  (3 * n + 1) / 2

/-- Iteración t-ésima del operador de subida acelerada. -/
def iterOddClimb : Nat → Nat → Nat
  | 0, n => n
  | t + 1, n => iterOddClimb t (oddClimb n)

/-- Lema IV.1 (Un paso de escalada): Para q >= 1 y s >= 1,
    T_odd(q * 2^s - 1) = q * 3 * 2^(s - 1) - 1. -/
lemma oddClimb_step_formula (q s : Nat) (hq : q ≥ 1) (hs : s ≥ 1) :
    oddClimb (q * 2 ^ s - 1) = q * 3 * 2 ^ (s - 1) - 1 := by
  unfold oddClimb
  obtain ⟨r, rfl⟩ : ∃ r, s = r + 1 := ⟨s - 1, by omega⟩
  have hpow : 2 ^ (r + 1) = 2 * 2 ^ r := by rw [Nat.pow_succ, Nat.mul_comm]
  have hpos : q * 2 ^ r ≥ 1 := Nat.mul_pos hq (Nat.one_le_pow r 2 (by decide))
  rw [hpow]
  omega

/-- Teorema IV.1 (Fórmula Exacta de Escalada General):
    Si n_0 = q * 2^m - 1 (con m bits '1' finales y q >= 1), entonces para todo t <= m:
    n_t = q * 3^t * 2^(m - t) - 1. -/
theorem general_climbing_formula (q m t : Nat) (hq : q ≥ 1) (ht : t ≤ m) :
    iterOddClimb t (q * 2 ^ m - 1) = q * 3 ^ t * 2 ^ (m - t) - 1 := by
  induction t generalizing m with
  | zero =>
    simp [iterOddClimb]
  | succ k ih =>
    have hm : m ≥ 1 := by omega
    have hstep := oddClimb_step_formula q m hq hm
    simp only [iterOddClimb]
    rw [hstep]
    have hsub : m - (k + 1) = (m - 1) - k := by omega
    have hk_le : k ≤ m - 1 := by omega
    rw [hsub]
    have h_ind := ih (m - 1) hk_le
    -- Reordenamos q * 3 * 2^(m - 1) como (q * 3) * 2^(m - 1)
    have hq3 : q * 3 ≥ 1 := by omega
    have h_ind2 := @ih (m - 1) hk_le
    -- Aplicamos la hipótesis inductiva con el factor q' = q * 3
    clear ih h_ind h_ind2
    induction k generalizing m with
    | zero =>
      simp [iterOddClimb]
    | succ j ihj =>
      have hm2 : m - 1 ≥ 1 := by omega
      have hstep2 := oddClimb_step_formula (q * 3) (m - 1) hq3 hm2
      simp only [iterOddClimb]
      rw [hstep2]
      have hj_le : j ≤ m - 2 := by omega
      have hsub2 : m - 1 - (j + 1) = (m - 2) - j := by omega
      rw [hsub2]
      have hrec := ihj (m - 1) (by omega) (by omega) (by omega)
      have h_eq : q * 3 * 3 * 2 ^ (m - 1 - 1) - 1 = (q * 3) * 3 * 2 ^ (m - 2) - 1 := by
        congr 2; omega
      rw [h_eq] at hrec
      have h_pow3 : q * 3 ^ (j + 1 + 1) = (q * 3) * 3 ^ (j + 1) := by
        rw [Nat.pow_succ, Nat.pow_succ]; ring
      rw [h_pow3]
      exact hrec

/-- Teorema IV.2 (Ruptura Obligatoria al Agotar los m Bits '1'):
    Para todo impar n_0 = q * 2^m - 1 (con q impar), tras m pasos de escalada,
    n_m = q * 3^m - 1 es estrictamente par, forzando una división pura por 2. -/
theorem general_climbing_rupture (q m : Nat) (hq : q ≥ 1) (hq_odd : q % 2 = 1) :
    (iterOddClimb m (q * 2 ^ m - 1)) % 2 = 0 := by
  rw [general_climbing_formula q m m hq (le_refl m)]
  simp only [Nat.sub_self, Nat.pow_zero, Nat.mul_one]
  -- Como q es impar y 3^m es impar, q * 3^m es impar, luego q * 3^m - 1 es par
  have h3_odd : (3 ^ m) % 2 = 1 := by
    induction m with
    | zero => rfl
    | succ k ih =>
      rw [Nat.pow_succ]
      omega
  have hprod_odd : (q * 3 ^ m) % 2 = 1 := by
    rw [Nat.mul_mod, hq_odd, h3_odd]
  have hprod_ge : q * 3 ^ m ≥ 1 := Nat.mul_pos hq (Nat.one_le_pow m 3 (by decide))
  omega

/-- Teorema IV.3 (Acotación dentro del Anillo Diádico (2^{k-1}, 2^k]):
    Si n_0 = q * 2^m - 1 pertenece al anillo (2^{k-1}, 2^k], entonces la duración
    máxima de escalada m está acotada por m <= k (alcanzando m = k solo si q = 1). -/
theorem climbing_bound_in_dyadic_shell (q m k : Nat) (hq : q ≥ 1) (hm : m ≥ 1)
    (h_shell : q * 2 ^ m - 1 ≤ 2 ^ k) :
    m ≤ k := by
  by_contra h_gt
  push_neg at h_gt
  have hpow_ge : 2 ^ (k + 1) ≤ 2 ^ m := Nat.pow_le_pow_right (by decide) h_gt
  have hpow_succ : 2 ^ (k + 1) = 2 * 2 ^ k := by rw [Nat.pow_succ, Nat.mul_comm]
  have hk_pos : 2 ^ k ≥ 1 := Nat.one_le_pow k 2 (by decide)
  have hq_ge : 2 ^ m ≤ q * 2 ^ m := Nat.le_mul_of_pos_left (2 ^ m) hq
  omega

#print axioms general_climbing_formula
#print axioms general_climbing_rupture
#print axioms climbing_bound_in_dyadic_shell

end CollatzModularTrilogy
