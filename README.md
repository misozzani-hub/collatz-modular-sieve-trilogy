# Hierarchical Modular Sieving, Relative Exhaustion Dynamics, and Diophantine Cycle Extinction in the Collatz System

[![License: MIT](https://shields.io)](https://opensource.org)
[![Python 3.8+](https://shields.io)](https://python.org)
[![Lean 4](https://shields.io)](https://lean-lang.org)

Official computational and formal verification repository supporting the three-part technical note series on the Collatz (3n + 1) dynamical system.

## 📚 Published Technical Notes & Software Archive (Zenodo)

1. **Technical Note I (Base Modular Sieve up to mod 48):**  
   *[Filtrado Modular, Exclusión de Clases Residuales y Cotas de Ascenso en la Dinámica de Collatz (3n+1): Nota Técnica Complementaria — Proyecto 369ROSAS]*  
   DOI: `10.5281/ZENODO.25035031`

2. **Technical Note II (Relative Exhaustion Error ε(n) & Markov Transition Matrices):**  
   *Nota Técnica II: Dinámica de Contracción Relativa, Cribado Jerárquico (mód. 48 y mód. 96) y Cotas de Escalada en el Sistema de Collatz*  
   DOI: `10.5281/ZENODO.25223753`

3. **Technical Note III (Diophantine Bounds, \(\log_2 3\) Convergents & Cycle Extinction):**  
   *Nota Técnica III: Obstrucciones Diofánticas, Aproximaciones de \(\log_2 3\) y Extinción de Ciclos No Triviales en el Cribado Modular de Collatz*  
   DOI: `10.5281/ZENODO.25249739`

4. **Archived Software & Formal Proofs (GitHub / Zenodo):**  
   DOI: `10.5281/ZENODO.25251750`

---

## 🛡️ Formal Verification in Lean 4 (`lean/CollatzModular.lean`)

The `lean/` directory contains a complete, standalone **Lean 4 Lake project** (`lakefile.toml` + `lean-toolchain` configured with Mathlib). All theorems below compile cleanly with **zero `sorry`s** and rely strictly on standard logical axioms (`propext`, `Quot.sound`).

### Verified Theorems Catalog

| Theorem Name | Technical Note | Mathematical Statement Formalized |
| :--- | :---: | :--- |
| `card_survivors_48` | **Note I** | Proves \(\vert{}S_{48}\vert{} = 8\) out of 48 residue classes (83.33% deterministic exclusion). |
| `survivors_48_coprime_6` | **Note I** | Proves every survivor r ∈ S₄₈ satisfies \(r \equiv 1 \pmod 2\) and \(r \not\equiv 0 \pmod 3\). |
| `even_contraction_invariance` | **Note II** | Proves relative error invariance under even halving: \(1 - \frac{n/2}{k/2} = 1 - \frac{n}{k}\). |
| `climbing_rupture_even` | **Note II** | Proves \(3^m - 1 \equiv 0 \pmod 2\) for all m ≥ 0, forcing parity rupture at step t = m. |
| `mersenne_orbit_bound` | **Note II** | Proves existence of an exact halving quotient q at the boundary \(n_0 = 2^m - 1\). |
| `eigenvalue_rho_48` | **Note II** | Proves the Perron–Frobenius dominant eigenvalue ρ₄₈ = 4/16 = 0.25 across all 8 rows of S₄₈. |
| `eigenvalue_rho_96` | **Note II** | Proves the Perron–Frobenius dominant eigenvalue ρ₉₆ = 4/32 = 0.125 across all 8 rows of S₉₆. |
| `cycle_closure_identity` | **Note III** | Proves the exact algebraic closure identity \(C = 3^a(n_b - n_0) + D n_b\) for \(D = 2^b - 3^a\). |
| `cycle_closure_divisibility` | **Note III** | Proves that \(D \mid C \implies D \mid 3^a(n_b - n_0)\) (modular return condition). |
| `convergent_8_5_denominator` | **Note III** | Verifies 2⁸ - 3⁵ = 13 for the first nontrivial upper convergent 8/5. |
| `zero_trace_convergent_8_5` | **Note III** | Proves \(\operatorname{Tr}(P_{8/5}) = 0\) over all 128 lifted subclasses of S₉₆ (\(\pmod{768}\)). |
| `convergent_27_17_factorization` | **Note III** | Verifies 2²⁷ - 3¹⁷ = 5,077,565 = 5 × 71 × 14,303. |

### How to Verify Locally or in Browser
* **Local build (Lake):**
  ```bash
  cd lean
  lake build
  ```
* **Instant browser check:** Copy the contents of `lean/CollatzModular.lean` and paste it directly into [live.lean-lang.org](https://lean-lang.org).

---

## 🔬 Computational Suite (`verify_trilogy.py`)

Uses Python's standard library (zero external dependencies) to verify:
* Exact surviving residue sets S₄₈ (16.67%), S₉₆ (8.33%), and S₁₉₂ (8.33%).
* Exact 8 × 8 sub-stochastic Markov transition matrices and spectral plateau (ρ₄₈ = 0.25 → ρ₉₆ = 0.125 → ρ₁₉₂ = 0.125).
* Full 27-bit dynamic programming cascade across 1,073,741,824 (8 × 2²⁷) paths for convergent 27/17, confirming that all 2,138,906 diagonal candidates collapse to **0 integer solutions** modulo 5,077,565.

```bash
python verify_trilogy.py
```

---

## 📁 Repository Structure

```text
collatz-modular-sieve-trilogy/
├── README.md                 # Documentation, DOIs, and theorem catalog
├── verify_trilogy.py         # Exact Python verification suite (Notes I–III)
├── LICENSE                   # MIT License
└── lean/
    ├── CollatzModular.lean   # Formal Lean 4 proofs (Notes I–III)
    ├── lakefile.toml         # Lean 4 Lake project configuration
    └── lean-toolchain        # Lean compiler version specification
```

## ✍️ Author & Citation

**[Maite Illescas Sozzani]** (2026). *Hierarchical Modular Sieving, Relative Exhaustion Dynamics, and Diophantine Cycle Extinction in the Collatz System*. GitHub / Zenodo.
