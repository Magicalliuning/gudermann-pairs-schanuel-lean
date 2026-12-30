# Arithmetic Classification of Gudermann Pairs (`arXiv:2612.03572v1`) via Schanuel's Conjecture (Lean 4)

A self-contained Lean 4 (`v4.34.1`, Mathlib `d13f23b7`) formalization of Section 6 (Proposition 6.17, Theorem 6.18, and Example 6.19) of Jesse D. Wei and Guo Wei, *Odd zeta values and the secant kernel, II: Euler–secant moment constants and the arithmetic of Gudermann pairs* (`arXiv:2612.03572v1`), reduced to OpenAI's MIT-verified Schanuel's Conjecture (`OAI.NumberTheory.Transcendence.schanuel` in `openai/math@0a7d702b`, independently verified at [`https://math.mit.edu/~drew/schanuel/`](https://math.mit.edu/~drew/schanuel/)).

## Main Theorems

- `GudermannPairs.not_both_algebraic`: For any positive Gudermann pair $x = \operatorname{gd}(y)$, $x$ and $y$ cannot both be algebraic over $\mathbb{Q}$.
- `GudermannPairs.classification`: Exhaustive disjoint algebraicity classification of $(x, y, z_r)$ (`Theorem 6.18`).
- `GudermannPairs.mean_point`: If the Euler–secant moment constant $C = -y(\pi/2)^{2r}$ is algebraic, then the corresponding mean-value point $x$ is transcendental.
- `GudermannPairs.at_most_one`: At most one index $r$ can make the scaled moment algebraic.
- `GudermannPairs.gd_pi` & `GudermannPairs.gd_e`: Transcendence of $\operatorname{gd}(\pi)$ and $\operatorname{gd}(e)$ (`Example 6.19`).

## Verification

```bash
chmod +x replay.sh && ./replay.sh
```

- Zero `sorry`, `admit`, `native_decide`, or custom `axiom` declarations.
- `#print axioms` strictly `[propext, Classical.choice, Quot.sound]`.
