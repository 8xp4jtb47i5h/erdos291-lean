module

public import Mathlib

@[expose] public section

/-!
# Erdős Problem 291: Steinerberger's generalization

The definitions and statement below are copied from Formal Conjectures
(`FormalConjectures/ErdosProblems/291.lean` at commit `f606af160664c5a10952e9a957b100a1cd45bbeb`) under the
Apache License 2.0.
-/

namespace Erdos291

/--
$L_n$ is the least common multiple of $\{1,\ldots,n\}$.
-/
def L (n : ℕ) : ℕ :=
  (Finset.Icc 1 n).lcm (fun x ↦ x)

/--
$a_n$ is defined by $\sum_{1\leq k\leq n}\frac{1}{k}=\frac{a_n}{L_n}$.
-/
def a (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.Icc 1 n, L n / k

/--
More generally, if $p$ is an odd prime and the leading digit of $n$ in base $p$ is $p-1$, then
$p\mid (a_n,L_n)$. (For $p = 2$ this fails: the leading digit is $1$ and $H_1 = 1$.) There is in
fact a necessary and sufficient condition: a prime $p\leq n$ divides $(a_n,L_n)$ if and only if
$p$ divides the numerator of $1+\cdots+\frac{1}{k}$, where $k$ is the leading digit of $n$ in base
$p$. To see this, write $a_n = \frac{L_n}{1}+\cdots+\frac{L_n}{n}$ and let $q$ be the largest power
of $p$ not exceeding $n$. Every term $\frac{L_n}{i}$ with $q\nmid i$ is divisible by $p$, and the
terms with $i = jq$, $1\leq j\leq k$, sum to $M\left(1+\cdots+\frac{1}{k}\right)$, where
$M = L_n/q$ is prime to $p$. (The claim about $p-1$ follows because $p$ divides the numerator of
$1+\cdots+\frac{1}{p-1}$ for every odd prime $p$.)
-/
theorem erdos_291.variants.steinerberger_generalization (n p : ℕ) (hp : p.Prime) (hpn : p ≤ n) :
    let k := n / p ^ Nat.log p n;
    p ∣ Nat.gcd (a n) (L n) ↔ (p : ℤ) ∣ (∑ i ∈ Finset.Icc 1 k, (1 : ℚ) / i).num := by
  sorry

end Erdos291
