
# An unconditional odd-kernel dichotomy on prime exponents of \(2^n+3\)

*AI-assisted proof note. This is a parity-kernel result, not a squarefree-infinitude proof.* No unproved distribution of Fermat quotients or Artin primitive roots is used.

For a prime exponent \(n\equiv7\bmod20\), put \(N_n=2^n+3\). Call an odd prime \(q\) **active** at this row if \(v_q(N_n)\) is odd and \((q/n)=-1\). This term is only used below as a description of the Jacobi contribution. We have
\[
 \left(\frac{N_n}{n}\right)=\left(\frac5n\right)=-1,
\]
by Fermat and quadratic reciprocity. So there is an active prime at every such row. None is at most 5: 2 and 3 do not divide \(N_n\), and \(5\nmid N_n\) since \(n\equiv3\bmod4\). Also \(n\nmid N_n\) for these n.

**Claim.** For every \(K\ge1\), either there are at least \(K\) distinct common Wieferich primes for \(2,3\), or there is a fixed reduced progression of prime exponents \(n\equiv7\bmod20\) on which \(K\) specified distinct primes have odd valuation in \(N_n\). More specifically, each common Wieferich prime obtained in the alternative has a prime row at which it is active and is of the locked type described below. In particular, if there are only finitely many common Wieferich primes, \(\omega(\operatorname{sf}(N_n))\) is unbounded on prime exponents; for every given K its level K occurs throughout a positive-density progression. Infinitely many distinct primes are active at some prime row unconditionally, whether the locked alternative predominates or not.

## Progression induction

Maintain a reduced progression within \(n\equiv7\bmod20\) with all modulus prime factors \(\le B\), no active primes \(\le B\), and a list of forced odd-valuation primes \(\le B\) with Jacobi symbol \(+1\). Start with modulus 20 and \(B=5\).

Choose a prime \(n_0>B\) in the current progression and let \(q>B\) be its least active prime. We can preserve inactivity of every prime \(p<q\) while still freely choosing the residue of \(n\) modulo \(q\):
- If \(p\ne n_0\) and \((p/n_0)=+1\), preserving \(n\bmod4p\) preserves its positive symbol. There is no need to preserve its valuation unless it is a forced prime, whose local condition is already in the old progression.
- If \(p\ne n_0\) and \((p/n_0)=-1\), its valuation \(e=v_p(N_{n_0})\) is even, by minimality of \(q\). Preserve \(n\bmod\operatorname{ord}_{p^{e+1}}2\) and \(n\bmod4p\). These congruences preserve its signed contribution. They are reduced at \(n_0\): if \(n_0\mid\operatorname{ord}_{p^{e+1}}2\) with \(p\ne n_0\), then \(n_0\mid p-1\), contradicting \((p/n_0)=-1\).
- If \(p=n_0<q\), preserve its nondivisibility using the period \(\operatorname{ord}_p2<p\). This congruence is reduced. The primes 2 and 3 are harmless.

All the moduli mentioned so far have prime factors below \(q\), and agree at \(n_0\). For the new prime put \(d=\operatorname{ord}_q2\), \(2^\lambda\equiv-3\bmod q\), \(h=v_q(2^d-1)\), and \(w=v_q(2^\lambda+3)\), with \(0\le\lambda<d\). Preserve \(n\equiv n_0\bmod d\); this is reduced because \(n_0\mid d\) would imply \(q\equiv1\bmod n_0\), contrary to activity. Also \(q\ne n_0\).

If \(w<h\), the valuation at every tame lift is exactly \(w\), so it is odd at all lifts because it is odd at \(n_0\). If \(w\ge h\) and \(h\) is odd, all but one residue of \(n\bmod q\) among those tame lifts has exact odd valuation \(h\); this follows by expanding \(2^{\lambda+dt}\) modulo \(q^{h+1}\), where its linear coefficient after division by \(q^h\) is a unit. In either case choose a nonzero residue \(n\bmod q\) with \((q/n)=+1\), keeping odd valuation. Such a residue exists: with \(n\bmod4\) already fixed, half of the nonzero residues mod q give the positive symbol, and \(q\ge7\) leaves room to avoid the one possible cancellation residue. Add \(q\) to the forced list.

In the remaining **locked** case \(w\ge h\) and \(h\) is even, \(q\) is common Wieferich: \(h\ge2\) gives \(2^d\equiv1\bmod q^2\), and \(2^\lambda\equiv-3\bmod q^2\) gives the same depth for \((-3)^d\). Record \(q\) in the locked list instead. Regardless of its future valuation, make \(q\) inactive by choosing a unit residue \(n\bmod q\) with positive Jacobi symbol.

In both cases CRT produces a new reduced progression, since all preceding moduli avoided \(q\); its prime factors are at most \(q\). Dirichlet provides infinitely many primes in it. With \(B\) replaced by \(q\), the induction continues: the next active prime must be strictly larger. After \(2K-1\) stages one list has size at least \(K\). If the locked list is finite, continued iteration necessarily supplies arbitrarily many forced primes. Each new lock is a concrete common Wieferich witness at a genuine prime row; this is a dichotomy, not a proof of infinitely many common Wieferich primes.

The odd-factor conclusion is about suitable fixed progressions, not a density-one statement about the count of odd kernel factors on all prime exponents. It does not exclude an unrelated square divisor of the same value.


For \(2^n-3\), the same induction starts on \(n\equiv11\bmod20\). Its global symbol is \((-1/n)=-1\) and 5 is inactive since \((5/n)=+1\). Use \(3\) in place of the tame target \(-3\). This gives the individual dichotomy for the minus sign, not simultaneous counts for both signs.

## Exact lock signature

Consider the \(+3\) induction on prime n≡7 mod20. An active prime q has odd valuation in \(2^n+3\) and \((q/n)=-1\). In the only locked case the tame phase \(2^\lambda\equiv-3\bmod q\), \(d=\operatorname{ord}_q(2)\), has \(w=v_q(2^\lambda+3)\ge h=v_q(2^d-1)\) with h even, hence h≥2. The odd active valuation is then at least h+1. For clarity define
\[
 A=\frac{\log(2^{q-1})}{q^h},\quad B=\frac{\log(3^{q-1})}{q^h}.
\]
Here A is a q-adic unit; B is integral because the high tame congruence gives \((-3)^d\equiv1\bmod q^h\). Reduction of the odd high owner gives \(n A\equiv B\bmod q\). Since n is prime and n≠q (as \(2^n+3\equiv5\bmod n\)), B is a unit also. In particular the two Wieferich depths must be exactly equal to the same even \(h\), not merely both at least two. Its first nontrivial slope \(a=B/A\bmod q\) satisfies
\[
 \left(\frac{-a}{q}\right)=-1,
\]
by reciprocity at the 3 mod 4 prime exponent.

Thus the rank-two principal logarithm form \(A r^2+B t^2\) is anisotropic modulo q. For all integers r,t not both zero (with \(v_q(0)=+\infty\)),
\[
 v_q\!\left((2^{r^2}3^{t^2})^{q-1}-1\right)
 =h+2\min\{v_q(r),v_q(t)\}.
\]
Proof: factor the common power of q in r,t and use the nonzero value of the quadratic form on the remaining primitive pair; at odd q the valuation of the p-adic log equals that of the corresponding principal unit minus one. In particular the base −6 has EXACT same depth h (take r=t=1), not a deeper common lift.

For a fixed additive relation x+y=z of signed rational S-units on the generators 2,3, let \(\xi_x,\xi_y,\xi_z\) be the Teichmüller lifts at q. Write \(x=\pm2^{u_x}3^{v_x}\), likewise for y,z, and put \(C_2=xu_x+yu_y-zu_z\), \(C_3=xv_x+yv_y-zv_z\). Expansion of \(x/\xi_x\) gives
\[
 \xi_x+\xi_y-\xi_z\equiv q^h(C_2 A+C_3B)\pmod {q^{h+1}}.
\]
Thus if \(C_2,C_3\) are units and \(C_2/C_3\) is a square mod q, this additive defect has exact depth h. For 1+2=3, the prohibited equality would give \(a=2/3\); for 1+3=4 it would give \(a=8/3\). The negatives of both ratios have the squareclass of −6, which is a square mod q at every odd tame owner since \((2/q)=(-3/q)\). Therefore BOTH Teichmüller defects have EXACT depth h at every locked q in the first family. In particular the earlier affine label degeneracy \(3B=2A\bmod q\) cannot occur in this depth-normalized true lock.

## A second independent prime-exponent congruence class

The same induction for \(+3\) starts on n≡17 mod100. Here n≡1 mod4, \((5/n)=-1\), and 5 has exact valuation 2 because \(2^{17}+3=25\cdot5243\), \(5\nmid5243\), and \(2^{100}\equiv1\pmod {125}\). No q≤5 is active. Its lock condition is \((a/q)=-1\), rather than \((-a/q)=-1\). A q≡3 mod4 cannot lock both starting families. A shared lock q≡1 mod4 additionally needs \(v_2(d)\le1\), since otherwise the tame phase fixes n mod4. In that case \((2/q)=(-3/q)=+1\) forces q≡1 mod24. Consequently if the odd-kernel count were bounded on both starting families, either there are infinitely many shared-compatible locks q≡1 mod24 with \(v_2(d)\le1\), or the two families have disjoint infinite lock subfamilies (in particular requiring opposite quadratic slope signs at q≡3 mod4 if the q≡1 mod4 alternatives are finite). This is a restriction, not an elimination.

## First nontrivial depth pool and weighted screens

For any fixed target with tame support and \(h_p=v_p(2^{d_p}-1)\), the condition
\[
 p^{h_p+1}\mid 2^n-s
\]
is empty or is one class modulo \(p d_p\), even when p is common Wieferich. The period is exact by LTE. It is the same group order used in the [GRH/PCC shifted-power candidate pools](shifted-powers-pcc-lifted-orders.md) (no dependence on e other than this first nontrivial step). Thus all joint-order cutoff proofs, including the strong-PCC explicit \(U\le4n^2\) lower-proportion results, exclude **simultaneously** ordinary squares and these higher lifts in their order range, with no extra prime pool. The finite local upper bounds used only equality of tame orders and omitted p=11 where \(h_p=1\); they are still valid. For \(h_p>1\) this says nothing about values divisible by p² but not p^(h_p+1). Every active lock does belong to the first nontrivial step, so it is excluded wherever that enlarged screen succeeds.

The [unconditional global rational-owner and residual-index denominator budgets](plus-three-global-rational-owner-budget.md) also apply to the **least exponent in this first nontrivial class** (when it exists): its period is \(p d_p\), its tame marker statements are unchanged, and the anchored ordinary reciprocal-totient tail used only the extra factor p in this period. One can therefore screen entire locked subfamilies of these label types even if they are common Wieferich. The remaining true locked labels and ordinary owners at higher uncontrolled joint order remain open.


