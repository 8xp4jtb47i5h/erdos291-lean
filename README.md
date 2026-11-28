# Erdős Problem 291: Steinerberger's criterion, in Lean 4

Let `L_n = lcm(1, …, n)` and `a_n = Σ_{i ≤ n} L_n / i`, so that `1 + 1/2 + ⋯ + 1/n = a_n / L_n`.
[Erdős Problem 291](https://www.erdosproblems.com/291) asks how often `gcd(a_n, L_n) = 1`.
The problem page records the following criterion. This repository proves it as stated in
[Formal Conjectures](https://github.com/google-deepmind/formal-conjectures)
(`Erdos291.erdos_291.variants.steinerberger_generalization`).

> For a prime `p ≤ n`, let `k` be the leading digit of `n` in base `p`. Then `p ∣ gcd(a_n, L_n)`
> if and only if `p` divides the numerator of `H_k = 1 + 1/2 + ⋯ + 1/k`.

## The proof

Let `q = p^e` with `e = ⌊log_p n⌋ ≥ 1`, so `q ≤ n < p q`, `1 ≤ k < p`, and `p ∣ L_n`.

1. `p^(e+1) ∤ L_n`, because every `i ≤ n` has `p`-adic valuation at most `e`. So
   `M = L_n / q` is prime to `p`.
2. If `q ∤ i`, then `p ∣ L_n / i`. Otherwise `q` would be coprime to `L_n / i` and would
   divide `i`.
3. The `i ≤ n` with `q ∣ i` are `i = j q` with `1 ≤ j ≤ k`, and `L_n / (j q) = M / j`. Hence
   `p ∣ a_n ⟺ p ∣ X`, where `X = Σ_{j ≤ k} M / j`.
4. With `K = k!` and `A = Σ_{j ≤ k} K / j`, we have `X K = M A`, `H_k = A / K`, and
   `den(H_k) ∣ K`. Since `p ∤ K` and `p ∤ M`, both `p ∣ X` and `p ∣ num(H_k)` are equivalent
   to `p ∣ A`.

## Repository map

- `Challenge.lean`: the definitions and statement, copied verbatim from Formal Conjectures. This
  is the file to audit.
- `Solution.lean`: the same declaration, proved.
- `E291/Defs.lean`: the same definitions, for the proof development.
- `E291/Proof.lean`: the proof.
- `comparator.json`: the declarations that `lake comparator` checks against `Challenge.lean`.
- `formalization.yaml`: provenance, authorship, automation and review information.

## Build and check

```bash
lake exe cache get
lake build
scripts/verify-comparator.sh
```

## Provenance

The Lean code was written by an AI agent (Claude Opus 5.5, in Claude Code) under the direction of
the maintainer. It has been checked by the Lean kernel and Comparator, not reviewed line by line
by a human. See `formalization.yaml`.

This project is prepared for the [Palomar registry](https://palomar-registry.org/).

## Licence

Apache License 2.0. See `LICENSE`.
