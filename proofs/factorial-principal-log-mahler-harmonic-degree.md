# Exact harmonic-dependent Mahler degree of the true factorial principal logarithm
AI-assisted partial result, 28 December 2026. Global compression, not singleton factorial square-owner exclusion.

Let p be odd, f(n)=(-1)^n prod_{p∤j≤n} j (=-Gamma_p(n+1)), extended continuously to Z_p. Let L(x)=p^{-1} log f(x) ∈ Z_p using Iwasawa logarithm on units, and g(x)=L(x+1)-L(x). The exact unit-step factorial recurrence gives g(x)=p^{-1}log(x+1) if x+1∈Z_p^× and 0 otherwise. At physical n<p, -L(n) mod p is q_p(n!)=((n!)^{p-1}-1)/p mod p. Thus L captures the true wild digit, not merely a formal lift.
For continuous h:Z_p→Z_p, let D_e(h) be the minimum degree of an integer-valued polynomial in Q_p[X] congruent to h at every x mod p^e.

**Theorem.** For 1≤e≤p-2, let H_e=sum_{j=1}^e 1/j∈Z_p. Then
  D_e(g)=(p-1)(e+1) if H_e is a p-unit, and D_e(g)=(p-1)e if H_e=0 mod p.
  D_e(L)=D_e(g)+1.
In particular D_1(L)=2p-1 exactly.

## Direct two-disk proof
Translate to h(x)=g(x-1), so h(x)=p^{-1}log x for x unit and zero otherwise. Translation preserves minimum degree. The function h is invariant under x→ζx for every Teichmüller unit ζ in μ_{p-1}⊂Z_p. Given any integer-valued polynomial approximant P(x) mod p^e, replace it by (p-1)^{-1}sum_ζ P(ζx). This preserves its pointwise approximation and integer-valuedness, does not raise degree, and keeps only powers x^{k(p-1)}. Thus it suffices to find minimum y-degree of Q(y) under substitution y=x^{p-1}; the corresponding x-degree is (p-1) times this degree.

As x varies over units, y varies over precisely 1+pZ_p, since raising to p-1 is an automorphism on principal units via log/exp. For such y, h(x)=log y/[p(p-1)]. For all nonunits, y lies in p^{p-1}Z_p, including y=0.

Set
  T_e(y)=[p(p-1)]^{-1}sum_{j=1}^e (-1)^{j+1}(y-1)^j/j.
This matches h on the unit y-disk mod p^e. The omitted log terms have valuation k-1-v_p(k)≥e when k≥e+1: obvious for k<p, and for k≥p the minimum is p-2≥e. In the t coordinate y=1+pt, T_e has nonzero top coefficient at degree e with valuation e-1.
If Q has y-degree less than e, matching on the unit disk would force all t coefficients of Q(1+pt)-T_e(1+pt) divisible by p^e, by evaluation at t=0,…,e and invertible Vandermonde modulo p (e<p); its top coefficient violates that. Hence the minimum y-degree is at least e.
More generally, if Q has degree≤e and matches on the unit disk, the same Vandermonde forces each coefficient of Q-T_e in the basis (y-1)^j divisible by p^{e-j} for j≤e. All are integral. But
  T_e(0)=-H_e/[p(p-1)].
If H_e is a p-unit, T_e(0) is nonintegral and so is Q(0), contradicting h(0)=0. Thus in this case Q must have degree≥e+1.

For H_e=0 mod p, T_e(0) is integral. Put λ=-T_e(0)(-1)^e and Q(y)=T_e(y)+λ(y-1)^e. Then Q(0)=0 and its correction is divisible by p^e on the unit disk. This has degree≤e.
For H_e a p-unit, put λ=-T_e(0)(-1)^{e+1} of valuation -1; use Q(y)=T_e(y)+λ(y-1)^{e+1}. Again Q(0)=0 and correction divisible by p^e on units; degree≤e+1.
In both constructions coefficients have valuation≥-1. At every nonunit y∈p^{p-1}Z_p, Q(y)-Q(0) is divisible by p^{p-2}, hence by p^e. Consequently Q(x^{p-1}) matches h globally and is automatically integer-valued. This proves exact minimum degrees of h and g.

Finally write the Mahler expansion of continuous functions on Z_p. Its coefficients are a_k(h)=Δ^k h(0), Δ is unit forward difference. Mod p^e agreement is coefficientwise equivalent; integer-valued polynomials of degree D precisely have finite Mahler expansions of degree D with coefficients integral. Since ΔL=g, we have a_{k+1}(L)=a_k(g). The maximum nonzero coefficient index for g is positive by the theorem, so D_e(L)=D_e(g)+1.

## Independent finite-difference verification of the top block
For completeness the earlier operator calculation gives independent explanation for the H_e factor. Let E be unit shift, Δ=E-1, Q=E^p-1, R=(Q-Δ^p)/p. On residue ball x+1=r+pt with r∈{1,…,p-1}, g(x)=g(r-1)+sum_{k≥1}(-1)^{k+1}p^{k-1}t^k/(k r^k), zero on r=0. For 1≤j≤e, Q^j g divisible by p^{j-1}; modulo p, normalized function equals F_j(r)=(-1)^{j+1}(j-1)!r^{p-1-j}. Since R on residue polynomials degree<p reduces to log(E)=ordinary derivative D, expand Δ^{ep}=(Q-pR)^e and divide by p^{e-1}. The j=0 term disappears mod p; all others sum to
   ∑_{j=1}^e binom(e,j)(-1)^{e-j}D^{e-j}F_j = (-1)^{e-1} H_e D^{e-1}F_1.
Here F_j=(1/j)D^{j-1}F_1 and the alternating binomial reciprocal sum equals H_e. The resulting degree is p-1-e if H_e≠0; if H_e=0 it vanishes, dropping the top block. The direct construction above proves exact lower endpoint in that latter case.

## Verification and scope
Independent direct finite differences for p odd primes ≤73 and 1≤e≤min(12,p-2): 209 cases PASS. H_e=0 cases (p,e,D_e(g))=(11,3,30),(11,7,70),(61,10,600) all at exact e(p-1). Standalone code saved in durable note [`factorial-principal-log-mahler-degree.py`](../checks/factorial-principal-log-mahler-degree.py). Companion signed-f Mahler bound has 196 independent checks in [`factorial-global-mahler-degree.py`](../checks/factorial-global-mahler-degree.py).
At a physical owner p²|n!+c, p∤c, the wild condition is L(n)=p^{-1}log(-c) mod p in addition to tame residue. This checks one index only and is not excluded by global degree theorem. The necessity to reconcile the unit disk with nonunit x=0 creates the harmonic degree drop.
The standard Morita function and Dwork/Barsky coefficient formula are classical: D. Barsky, On Morita's p-adic gamma function, Math. Proc. Cambridge Philos. Soc. 89(1) (1981), 23–27, DOI https://doi.org/10.1017/S030500410005790X; related publicly available seminar version https://numdam.org/item/GAU_1977-1978__5__A1_0.pdf. The exact harmonic-dependent minimal-degree calculation uses elementary invariance and interpolation, not a new foundational gamma formula. No priority claim.
