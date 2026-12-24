# Hierarchical Modular Sieving, Relative Exhaustion Dynamics, and Diophantine Cycle Extinction in the Collatz System

[![License: MIT](https://shields.io)](https://opensource.org)
[![Python 3.8+](https://shields.io)](https://python.org)
[![Lean 4](https://shields.io)](https://lean-lang.org)

Official computational and formal verification repository supporting the unified preprint and three-part technical note series on the Collatz (\(3n + 1\)) dynamical system.

## 📚 Published Preprint, Technical Notes & Software Archive (Zenodo)

1. **Unified Preprint (Full Synthesis + Lean 4 & Python Integration):**  
   *Hierarchical Modular Sieving, Relative Exhaustion Dynamics, and Diophantine Cycle Extinction in the \(3n+1\) Problem*  
   DOI: `https://doi.org.10.5281/ZENODO.25271832`

2. **Technical Note I (Base Modular Sieve up to mod 48):**  
   *Filtrado Modular, Exclusión de Clases Residuales y Cotas de Ascenso en la Dinámica de Collatz (3n+1): Nota Técnica Complementaria — Proyecto 369ROSAS*  
   DOI: `https://doi.org.10.5281/ZENODO.25035031`

3. **Technical Note II (Relative Exhaustion Error \(\varepsilon(n)\) & Markov Transition Matrices):**  
   *Nota Técnica II: Dinámica de Contracción Relativa, Cribado Jerárquico (mód. 48 y mód. 96) y Cotas de Escalada en el Sistema de Collatz*  
   DOI: `https://doi.org.10.5281/ZENODO.25223753`

4. **Technical Note III (Diophantine Bounds, \(\log_2 3\) Convergents & Cycle Extinction):**  
   *Nota Técnica III: Obstrucciones Diofánticas, Aproximaciones de \(\log_2 3\) y Extinción de Ciclos No Triviales en el Cribado Modular de Collatz*  
   DOI: `https://doi.org.10.5281/ZENODO.25249739`

5. **Archived Software & Formal Proofs (GitHub / Zenodo `v1.6.0`):**  
   DOI: `https://doi.org.10.5281/ZENODO.25251750`

---

## 🛡️ Formal Verification in Lean 4 (`lean/`)

The `lean/` directory contains a complete, standalone **Lean 4 Lake project** (`lakefile.toml` + `lean-toolchain` configured with `Mathlib`). All **24 theorems** across `CollatzModular.lean`, `ModularDP2717.lean`, and `NegativeDuality.lean` compile cleanly with **zero `sorry`s**.

### Verified Theorems Catalog

| Theorem Name | Module | Mathematical Statement Formalized |
| :--- | :---: | :--- |
| `card_survivors_48` | `CollatzModular` | Proves \(\vert{}S_{48}\vert{} = 8\) out of 48 residue classes (83.33% deterministic exclusion). |
| `survivors_48_coprime_6` | `CollatzModular` | Proves every survivor \(r \in S_{48}\) satisfies \(r \equiv 1 \pmod 2\) and \(r \not\equiv 0 \pmod 3\). |
| `even_contraction_invariance` | `CollatzModular` | Proves relative error invariance under even halving: \(1 - \frac{n/2}{k/2} = 1 - \frac{n}{k}\). |
| `climbing_rupture_even` | `CollatzModular` | Proves \(3^m - 1 \equiv 0 \pmod 2\) for all \(m \ge 0\), forcing parity rupture at step \(t = m\). |
| `mersenne_orbit_bound` | `CollatzModular` | Proves existence of an exact halving quotient \(q\) at the boundary \(n_0 = 2^m - 1\). |
| `eigenvalue_rho_48` | `CollatzModular` | Proves the Perron–Frobenius dominant eigenvalue \(\rho_{48} = 4/16 = 0.25\) across all 8 rows of \(S_{48}\). |
| `eigenvalue_rho_96` | `CollatzModular` | Proves the Perron–Frobenius dominant eigenvalue \(\rho_{96} = 4/32 = 0.125\) across all 8 rows of \(S_{96}\). |
| `cycle_closure_identity` | `CollatzModular` | Proves the exact algebraic closure identity \(C = 3^a(n_b - n_0) + D n_b\) for \(D = 2^b - 3^a\). |
| `cycle_closure_divisibility` | `CollatzModular` | Proves that \(D \mid C \implies D \mid 3^a(n_b - n_0)\) (modular return condition). |
| `convergent_8_5_denominator` | `CollatzModular` | Verifies \(2^8 - 3^5 = 13\) for the first nontrivial upper convergent \(8/5\). |
| `zero_trace_convergent_8_5` | `CollatzModular` | Proves \(\operatorname{Tr}(P_{8/5}) = 0\) over all 128 lifted subclasses of \(S_{96}\) (\(\pmod{768}\)). |
| `convergent_27_17_factorization` | `CollatzModular` | Verifies \(2^{27} - 3^{17} = 5,077,565 = 5 \times 71 \times 14,303\). |
| `general_climbing_formula` | `CollatzModular` | Proves \(T_{\text{odd}}^t(q \cdot 2^m - 1) = q \cdot 3^t \cdot 2^{m-t} - 1\) for all \(t \le m\) and \(q \ge 1\). |
| `general_climbing_rupture` | `CollatzModular` | Proves mandatory parity rupture \(q \cdot 3^m - 1 \equiv 0 \pmod 2\) upon exhausting \(m\) trailing `1`-bits. |
| `climbing_bound_in_dyadic_shell` | `CollatzModular` | Proves maximum continuous climbing inside \((2^{k-1}, 2^k]\) satisfies \(m \le k\) (\(m=k \iff q=1\)). |
| `task1_mod5_cascade_verified` | `ModularDP2717` | Proves via modular state-space DP that \(417,483\) of \(2,138,906\) diagonal paths in \(S_{96}\) satisfy \(C(17,27) \equiv 0 \pmod 5\). |
| `task2_mod71_cascade_verified` | `ModularDP2717` | Proves via modular state-space DP that \(28,997\) of \(2,138,906\) diagonal paths in \(S_{96}\) satisfy \(C(17,27) \equiv 0 \pmod{71}\). |
| `negative_cycle_sign_duality` | `NegativeDuality` | Proves that for lower convergents (\(D = 2^b - 3^a < 0\), \(C > 0\)), any closed cycle satisfies \(n_0 < 0\). |
| `lower_convergents_denominators` | `NegativeDuality` | Verifies \(2^1 - 3^1 = -1\), \(2^3 - 3^2 = -1\), and \(2^{11} - 3^7 = -139\). |
| `negative_cycle_1_1` | `NegativeDuality` | Proves via kernel reflection (`by decide`) that \(n_0 = -1\) is a fixed point for \(1/1\). |
| `negative_cycle_3_2` | `NegativeDuality` | Proves via kernel reflection that \(n_0 = -5\) generates a primitive 3-cycle (\(-5 \to -7 \to -10 \to -5\)). |
| `negative_cycle_11_7` | `NegativeDuality` | Proves via kernel reflection that \(n_0 = -17\) generates a primitive 11-cycle (\(-17 \to \dots \to -17\)). |
| `convergent_19_12_factorization` | `NegativeDuality` | Verifies \(2^{19} - 3^{12} = -7,153 = -(23 \times 311)\) and \(\binom{19}{12} = 50,388\). |
| `extinction_convergent_19_12` | `NegativeDuality` | Proves via pure kernel reflection (`by decide`) that \(0\) nontrivial negative cycles exist for \(19/12\) in \([-74, -2]\). |

### How to Verify Locally or in Browser
* **Local build (Lake):**
  ```bash
  cd lean
  lake build
  ```
* **Instant browser check:** Copy the contents of any `.lean` file in `lean/` and paste it directly into [live.lean-lang.org](https://lean-lang.org).

---

## 🔬 Computational Suite (`verify_trilogy.py` & `verify_negative_duality.py`)

Uses Python's standard library (zero external dependencies) to verify:
* **`verify_trilogy.py`:** Exact surviving residue sets \(S_{48}\), \(S_{96}\), and \(S_{192}\), exact \(8 \times 8\) Markov transition matrices (\(\rho_{48} = 0.25 \to \rho_{96} = 0.125 \to \rho_{192} = 0.125\)), and the full 27-bit dynamic programming cascade across \(1,073,741,824\) paths for convergent \(27/17\) (**0 integer solutions** modulo \(5,077,565\)).
* **`verify_negative_duality.py`:** Constructive recovery of the three negative cycles (\(-1, -5, -17\)) at lower convergents \((1/1, 3/2, 11/7)\) and exact modular DP extinction for convergent \(19/12\) (\(D = -7,153 = -23 \times 311\)).

```bash
python verify_trilogy.py
python verify_negative_duality.py
```

---

## 📁 Repository Structure

```text
collatz-modular-sieve-trilogy/
├── README.md                    # Documentation, DOIs, and 24-theorem catalog
├── verify_trilogy.py            # Positive-integer modular sieve & 27/17 DP suite
├── verify_negative_duality.py   # Negative-integer duality & 19/12 DP extinction suite
├── LICENSE                      # MIT License
└── lean/
    ├── CollatzModular.lean      # Formal Lean 4 proofs (15 structural & spectral theorems)
    ├── ModularDP2717.lean       # Modular DP verification in Lean 4 (p = 5 & p = 71)
    ├── NegativeDuality.lean     # Pure kernel-checked negative duality & 19/12 extinction (7 theorems)
    ├── lakefile.toml            # Lean 4 Lake project configuration
    └── lean-toolchain           # Lean compiler version specification
```

## ✍️ Author & Citation

**Maite Illescas Sozzanin** (2026). *Hierarchical Modular Sieving, Relative Exhaustion Dynamics, and Diophantine Cycle Extinction in the 3n+1 Problem*. GitHub / Zenodo (`10.5281/ZENODO.25251750`).





