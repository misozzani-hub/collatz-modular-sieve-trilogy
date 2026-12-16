# collatz-modular-sieve-trilogy
Suite de verificación computacional exacta para la trilogía de cribado modular de Collatz (mód. 48, 96, 192), estabilidad de Lyapunov de M(ε), matrices de Markov y extinción diofántica de ciclos no triviales (8/5 y 27/17).
# Hierarchical Modular Sieving, Relative Exhaustion Dynamics, and Diophantine Cycle Extinction in the Collatz System

[![License: MIT](https://shields.io)](https://opensource.org)
[![Python 3.8+](https://shields.io)](https://python.org)

Official computational verification repository supporting the three-part technical note series on the Collatz ($3n + 1$) dynamical system.

## 📚 Published Technical Notes (Zenodo)

1. **Technical Note I (Base Modular Sieve up to mod 48):**  
   *[Filtrado Modular, Exclusión de Clases Residuales y Cotas de Ascenso en la Dinámica de Collatz (3n+1): Nota Técnica Complementaria — Proyecto 369ROSAS]*  
   DOI: `10.5281/ZENODO.25035031`

2. **Technical Note II (Relative Exhaustion Error $\varepsilon(n)$ & Markov Transition Matrices):**  
   *Nota Técnica II: Dinámica de Contracción Relativa, Cribado Jerárquico (mód. 48 y mód. 96) y Cotas de Escalada en el Sistema de Collatz*  
   DOI: `10.5281/ZENODO.25223753`

3. **Technical Note III (Diophantine Bounds, $\log_2 3$ Convergents & Cycle Extinction):**  
   *Nota Técnica III: Obstrucciones Diofánticas, Aproximaciones de $\log_2 3$ y Extinción de Ciclos No Triviales en el Cribado Modular de Collatz*  
   DOI: `10.5281/ZENODO.25249739`

---

## 🔬 Key Results Verified by `verify_trilogy.py`

* **Modular Sieve & Surviving Sets:** Extracts the exact surviving residue classes $S_{48}$ ($8/48 = 16.67\%$), $S_{96}$ ($8/96 = 8.33\%$), and $S_{192}$ ($16/192 = 8.33\%$).
* **Markov Spectral Extinction:** Computes the exact $8 \times 8$ sub-stochastic transition matrices and Perron–Frobenius dominant eigenvalues ($\rho_{48} = 0.25 \to \rho_{96} = 0.125 \to \rho_{192} = 0.125$).
* **Zero-Trace Obstruction for Convergent $8/5$:** Proves analytically and computationally that $\operatorname{Tr}(P_{8/5}) = 0$ over $S_{96}$ ($D = 2^8 - 3^5 = 13$).
* **Cascading Diophantine Extinction for Convergent $27/17$:** Evaluates all $1,073,741,824$ ($8 \times 2^{27}$) sub-residues of $S_{96}$ via exact dynamic programming ($D = 2^{27} - 3^{17} = 5,077,565 = 5 \times 71 \times 14,303$), confirming that all $2,138,906$ diagonal paths collapse to **0 integer solutions**.

---

## 🚀 Quick Start

No external libraries are required (uses Python's standard library only). Run:

```bash
python verify_trilogy.py
```

## ✍️ Author & Citation

**[Maite Illescas Sozzani]** (2026). *Collatz Modular Sieve & Diophantine Extinction Verification Suite*. GitHub / Zenodo.
<a rel="me" href="https://mathstodon.xyz">Mathstodon</a>).
