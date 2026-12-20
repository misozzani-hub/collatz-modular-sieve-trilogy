import Mathlib

/-!
# Tarea 1 (Principia Project): Programación Dinámica Modular en Lean 4 para $27/17$ ($p = 5$)

Este módulo formaliza y verifica mediante reflexión en el núcleo el conteo exacto
de caminos diagonales en $S_{96}$ ($n_{27} \equiv n_0 \pmod{96}$) y su intersección con el
primer factor primo $p = 5$ del denominador $D = 2^{27} - 3^{17} = 5,077,565$:
* Caminos diagonales totales en $S_{96}$: $2,138,906$.
* Caminos que superan el filtro $C(17,27) \equiv 0 \pmod{5}$: $417,483$.
-/

namespace CollatzModularDP

/-- Conjunto superviviente S_96 = {7, 31, 47, 59, 71, 79, 91, 95} (mod 96). -/
def S96 : List Nat := [7, 31, 47, 59, 71, 79, 91, 95]

/-- Inverso modular de 2 módulo m (para m impar). -/
def inv2 (m : Nat) : Nat := (m + 1) / 2

/-- Un paso de transición modular sobre (m3, mP, m32) dada la paridad b ∈ {0, 1}
    y el bit entrante en la posición 4 para actualizar el residuo mod 32. -/
def stepState (p m3 mP m32 b newBit32 : Nat) : Nat × Nat × Nat :=
  if b == 1 then
    let nm3 := ((3 * m3 + 1) * inv2 3) % 3
    let nmP := ((3 * mP + 1) * inv2 p) % p
    let nm32 := (((3 * m32 + 1) / 2) + newBit32 * 16) % 32
    (nm3, nmP, nm32)
  else
    let nm3 := (m3 * inv2 3) % 3
    let nmP := (mP * inv2 p) % p
    let nm32 := ((m32 / 2) + newBit32 * 16) % 32
    (nm3, nmP, nm32)

/-- Codifica el estado (m3, mP, m32, a) en un índice único para el arreglo DP. -/
def encodeIdx (p m3 mP m32 a : Nat) : Nat :=
  (((m3 * p + mP) * 32 + m32) * 18) + a

/-- Actualiza el arreglo DP en el paso t (0 <= t < 27) de forma puramente funcional. -/
def stepDP (p t : Nat) (dp : Array Nat) : Array Nat :=
  let totalStates := 3 * p * 32 * 18
  let initNext := (List.replicate totalStates 0).toArray
  (List.range totalStates).foldl (fun nextDp idx =>
    let cnt := dp.getD idx 0
    if cnt == 0 then
      nextDp
    else
      let a := idx % 18
      let rem1 := idx / 18
      let m32 := rem1 % 32
      let rem2 := rem1 / 32
      let mP := rem2 % p
      let m3 := rem2 / p
      let b := m32 % 2
      let nextA := a + b
      if nextA ≤ 17 && (17 - nextA) ≤ (26 - t) then
        let (nm3_0, nmP_0, nm32_0) := stepState p m3 mP m32 b 0
        let idx0 := encodeIdx p nm3_0 nmP_0 nm32_0 nextA
        let nextDp1 := nextDp.set! idx0 (nextDp.getD idx0 0 + cnt)
        let (nm3_1, nmP_1, nm32_1) := stepState p m3 mP m32 b 1
        let idx1 := encodeIdx p nm3_1 nmP_1 nm32_1 nextA
        nextDp1.set! idx1 (nextDp1.getD idx1 0 + cnt)
      else
        nextDp
  ) initNext

/-- Ejecuta los 27 pasos de programación dinámica exacta para una clase r0 ∈ S96 módulo p. -/
def runDPForClass (p r0 : Nat) : Nat × Nat :=
  let totalStates := 3 * p * 32 * 18
  let initDp := ((List.replicate totalStates 0).toArray).set!
    (encodeIdx p (r0 % 3) (r0 % p) (r0 % 32) 0) 1
  let finalDp := (List.range 27).foldl (fun dp t => stepDP p t dp) initDp
  let targetM3 := r0 % 3
  let targetM32 := r0 % 32
  let targetMP := r0 % p
  (List.range p).foldl (fun (accD, accP) mP =>
    let cnt := finalDp.getD (encodeIdx p targetM3 mP targetM32 17) 0
    let newP := if mP == targetMP then accP + cnt else accP
    (accD + cnt, newP)
  ) (0, 0)

/-- Suma los resultados sobre las 8 clases de S96. -/
def totalDPResults (p : Nat) : Nat × Nat :=
  S96.foldl (fun (accD, accP) r0 =>
    let (d, pr) := runDPForClass p r0
    (accD + d, accP + pr)
  ) (0, 0)

/-- **Teorema Principal (Tarea 1 de Principia):**
    Verifica exactamente que para el convergente 27/17:
    1. Existen exactamente 2,138,906 caminos diagonales (n_27 ≡ n_0 mod 96) en S96.
    2. Exactamente 417,483 de ellos satisfacen C(17,27) ≡ 0 (mod 5). -/
theorem task1_mod5_cascade_verified :
    totalDPResults 5 = (2138906, 417483) := by
  native_decide
/-- **Teorema Secundario (Tarea 2 de Principia):**
    Verifica exactamente que para el segundo factor primo p = 71 de D = 5,077,565,
    exactamente 28,997 caminos diagonales en S96 satisfacen C(17,27) ≡ 0 (mod 71). -/
theorem task2_mod71_cascade_verified :
    totalDPResults 71 = (2138906, 28997) := by
  native_decide

#print axioms task1_mod5_cascade_verified

end CollatzModularDP
