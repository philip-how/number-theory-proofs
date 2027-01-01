# Ordinary contact banks: a power-saving exceptional fixed-shift census

Status: proved below using named external inputs Ogarko v2, classical large sieve, and (for the strict exponent gain) Ford's shifted-divisor bound. This is a census of fixed integer shifts with recurring square divisors, NOT squarefree infinitude for a fixed shift, and not a solution of the remaining #1102 P side question.

## 1. Positive-density ordinary high-order bank, with a fixed power margin

Let d_p=ord_p(2). Call an odd p ordinary when 2^{p-1} is not 1 mod p², so ord_{p²}(2)=p d_p. Ogarko, "More than one third of primes are non-Wieferich", arXiv:2612.36233v2, abstract explicitly states the lower natural density >0.336767575; its v2 includes a Lean formalization, not replayed here. This named input implies that for sufficiently large Y there are >π(Y)/3 ordinary primes ≤Y. Source: https://arxiv.org/abs/2612.36233 .

Fix small absolute c0=1/100. The prime number theorem shows that there are ≫Y/log Y ordinary primes with c0Y<p≤Y. For D=√Y/log Y, the product ∏_{j≤D}(2^j−1) has log O(D²), and every such prime with d_p≤D divides the product. Counting by log p≥log(c0Y) loses O(Y/log³Y) primes. Thus we have ≫Y/log Y ordinary primes with d_p>D. Even without the following Ford upgrade, setting D=c√Y with sufficiently small fixed c gives a positive-density bank of d_p>c√Y (log budget O(c²Y)).

There exists a fixed δ>0 for which we can take d_p>Y^{1/2+δ} on a positive-density ordinary bank. Indeed, apply Agrawal–Pollack, "Finite sets containing near-primitive roots", Proposition 4.3 (directly attributed to Ford Theorems 1(v), 6): for y≤√Y and 2y≤z≤y², z=y^{1+u}, the proportion of primes p≤Y for which p−1 has a divisor in (y,z] is O(u^η (log(2/u))^{-3/2}), η=1−(1+log log 2)/log 2>0. Primary author PDF https://www.pollack-math.net/nearprimitive.pdf p.7, lines 463–485 in indexed text; https://arxiv.org/abs/2006.15200 .

Take δ∈(0,1/20) fixed, y=Y^{1/2−2δ}, z=Y^{1/2+δ}. Here u=3δ/(1/2−2δ)→0 as δ→0; all ranges hold for large Y. If c0Y<p≤Y and √Y/log Y<d_p≤Y^{1/2+δ}, then m=(p−1)/d_p is a divisor of p−1 with (c0/2)Y^{1/2−δ}≤m≤√Y log Y, hence y<m≤z for large Y. The Ford exceptional proportion is smaller than 1/12 for sufficiently small fixed δ. Together with the ordinary prime density and the elementary low-order deletion, this gives constants δ>0, b>0 such that for all large Y the bank
B(Y)={c0Y<p≤Y: p ordinary, d_p>Y^{1/2+δ}}
has at least b Y/log Y primes. No effective numerical δ is claimed from the cited asymptotic. The version without Ford uses δ=0 and d_p>c√Y.

## 2. General deviation large sieve for residue contact sets

Let I be any interval of N consecutive integers, and for each p in B(Y), let R_p be an arbitrary set of exactly d_p residue classes modulo p. Write α_p=d_p/p∈(0,1), A=∑_{p∈B(Y)} α_p. Then A≫Y^{1/2+δ}/log Y.

For t∈I, define V(t)=∑_{p∈B(Y)} 1_{t mod p∈R_p}. Let S⊂I consist of t with V(t)≤A/2, and write K=|S|. Assume K>0. For each p let s_p=# {t∈S:t mod p∈R_p}, and n_{p,a}=# {t∈S:t≡a mod p}. Parseval plus Cauchy on each of the two residue sets gives
∑_{j=1}^{p−1}|∑_{t∈S} exp(2πijt/p)|²
= p∑_a n_{p,a}²−K²
≥ (s_p−α_p K)²/[α_p(1−α_p)].
The last equality/bound follows by minimizing ∑ n_{p,a}² given sums s_p and K−s_p: at least s_p²/d_p+(K−s_p)²/(p−d_p), then simplify.

The fractions j/p over distinct primes p≤Y and 1≤j<p are distinct modulo 1 and spacing ≥1/Y². The classical additive large sieve (Montgomery–Vaughan, "The large sieve", Mathematika 20 (1973), 119–134, Theorem 1, https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf ; doi:10.1112/S0025579300004708) bounds their summed Fourier squares by O((N+Y²)K), uniformly in interval origin. Summing the previous estimate and applying Cauchy gives
O((N+Y²)K) ≥ [∑_p(α_p K−s_p)]² / ∑_p α_p(1−α_p)
≥ (K A/2)²/A =K² A/4,
since ∑_p s_p=∑_{t∈S}V(t)≤K A/2. Therefore
K≪(N+Y²) log Y / Y^{1/2+δ}.
Uniformly, all but this many t have ≫Y^{1/2+δ}/log Y contacts. No independence or mean distribution assumption on the sets R_p is required.

## 3. Application to actual fixed integer shifts, both signs

For each sign ε=±1 and fixed integer C>0 choose R_p=−ε⟨2⟩ modulo p, where ⟨2⟩ has order d_p. Every counted contact C mod p∈R_p has p∤C and a positive n0≤d_p such that 2^{n0}+ε C≡0 mod p. Since p is ordinary, 2^{d_p}=1+p u mod p² with u≠0 mod p. For n=n0+d_p j, 2^n+ε C≡2^{n0}+ε C+p u j 2^{n0} mod p². Exactly one j modulo p makes it divisible by p², and gives n≤p d_p≤Y². More generally ord_{p^h}(2)=p^{h−1}d_p for every h≥1 by LTE; reduction of the subgroup from mod p^h to mod p has full kernel of size p^{h−1}. Thus for every h≥1 there is a unique exponent class mod p^{h−1}d_p giving p^h|2^n+εC, and p−1 of its p lifts mod p^h d_p have exact valuation h. Infinitely many positive n, arbitrarily large, realize each exact depth. Negative signed values at small n do not matter.

Take I any interval of N consecutive positive integers and Y=√N. Apart from O(N^{3/4−δ/2}log N) fixed shifts C in I, there are ≫N^{1/4+δ/2}/log N distinct ordinary primes p≤√N that each give every exact positive depth infinitely often. For each such p a first positive square congruence occurs at n≤N (and for minus sign one can add a period to exceed log₂ C if the initial n gives nonpositive value; recurrence has no such issue). Taking a union bound gives both signs simultaneously except O(N^{3/4−δ/2}log N) shifts. In particular the set of C≤X for which either signed sequence is eventually squarefree, has counting function O(X^{3/4−δ/2}log X), indeed the same bound uniformly in translated intervals. The unconditional-in-rank variant avoiding Ford has exponent 3/4 and log factor, still with named ordinary-prime density input.

The same applies to C=C0+M t for t in any interval of N consecutive integers with positive C and M>0 fixed. For p∤M the preimage of −ε⟨2⟩ under the affine bijection modulo p has d_p classes; simply remove primes dividing M. At p≥c0Y this deletes at most log M/log(c0Y) primes. Hence uniform even for growing M with log M=o(Y); in particular every fixed congruence progression of shifts has the same power-saving in its parameter N.

## 4. Scope

This strengthens mere shift-density-one recurrence by a uniform power saving and a polynomially large bank of genuine ordinary prime-square lift witnesses per individual nonexceptional C. It does not say that every C has such a contact; the exceptional set could contain a particular fixed C. Recurrent nonsquarefree rows are the opposite direction from fixed-shift squarefree infinitude, and do NOT settle property P. The theorem is logically conditional only on the named positive-density ordinary-prime input (and for δ>0 the established Ford divisor result); no unproved Artin or ERH assertion is used. Ogarko v2 is a named recent preprint rather than an independently replayed proof in this project.


# Part II. Weighted ordinary recurrence inside all small exponent progressions

Continuation of Part I, using the same named Ogarko v2 positive ordinary density and Ford fixed δ>0 high-order margin. This extends the census to actual exact-depth natural densities in each prescribed exponent progression, uniformly over many progressions. It is not fixed-shift squarefree infinitude.

Let Y→∞. From the previous bank B(Y) choose one dyadic subinterval (T,2T] inside [c0Y,Y] with ≫Y/log Y ordinary primes and d_p>Y^{1/2+δ}; denote its subbank B*. Partition into O(1) dyadic intervals, so such a bank exists. For distinct p,q∈B*, neither p|q−1 nor q|p−1: if p<q≤2T<2p, the only possible positive multiple of p below q is p itself, but q−1 is even and p odd. Thus p is coprime to every d_q (including d_p).

Let positive integer C vary in an arbitrary interval of N consecutive integers. Fix an exponent progression n=a+L t, t∈Z, L≥1, with 0≤a<L; fix ε=±1. Remove p|L from B*. For log L=o(Y), at most log L/log(c0Y)=o(Y/logY) primes are deleted. Write d'_p=d_p/gcd(d_p,L). The congruence 2^{a+L t}≈−ε C mod p (where ≈ means congruence) is solvable exactly when C lies in the residue set R_p=−ε 2^a⟨2^L⟩, which has d'_p classes. Since p ordinary and p∤L,
ord_{p^h}(2^L)=p^{h−1}d'_p
for every h≥1. Thus a contact modulo p lifts to one class of t modulo p^{h−1}d'_p at every depth h; precisely p−1 of its p refinements have exact depth h. This holds regardless of the sign for all sufficiently large positive t in the progression.

Put α_p=d'_p/p, w_p=1/(p d'_p), and μ=∑_{p∈B*,p∤L}w_p α_p=∑1/p² ≫1/(Y logY). We prove that except O((N+Y²)L logY/Y^{1/2+δ}) shifts in I,
W(C):=∑ w_p 1_{C mod p∈R_p} ≥ μ/2.
For S⊂I the exceptional set, K=|S|, s_p=# {C∈S:C mod p∈R_p}, the same residue Cauchy and additive large sieve as prior give
O((N+Y²)K) ≥ ∑_p (s_p−α_p K)²/[α_p(1−α_p)].
Since ∑w_p s_p≤K μ/2, weighted Cauchy makes this ≥ (K μ/2)² / ∑ w_p² α_p(1−α_p).
Now
∑w_p² α_p(1−α_p) ≤∑1/(p³ d'_p)
≤ L ∑1/(p³ d_p) ≪ L/(Y^{5/2+δ}logY),
using p>c0Y, d_p>Y^{1/2+δ}, #B*≪Y/log Y. Divide by μ² to get the displayed exceptional count.

For a nonexceptional C and each h≥2 define W_h(C)=∑_{contact p}1/(p^{h−1}d'_p). Since p≤Y, W_h≥Y^{2−h} W(C) ≫1/(Y^{h−1}logY). For each p, exact depth h has natural density (1−1/p)/(p^{h−1} d'_p) in the integer parameter t. If p,q are distinct, the ≥h conditions are each single congruences, and p,q are coprime to all d'_q,d'_p respectively. Their intersection is either empty or one class modulo the lcm, of density at most
1/(p^{h−1}d'_p q^{h−1}).
Indeed the lcm is p^{h−1}q^{h−1}lcm(d'_p,d'_q). Hence the sum over unordered pairs of exact-depth intersections is
≤ W_h ∑_{q∈B*}1/q^{h−1} ≪ W_h/logY
uniformly for all h≥2. Also the total single exact-density sum is at least (1−1/(c0Y))W_h. The finite union (all events periodic in t) therefore has actual natural density ≥(1−O(1/logY))W_h, by the first two Bonferroni terms. In particular for every h≥2, simultaneously for this C,
density_t{∃p∈B*: v_p(2^{a+L t}+ε C)=h} ≫1/(Y^{h−1}logY).
The implicit lower-bound constant can be taken independent of h because W_h uses p≤Y and the overlap bound is uniform for h≥2. This is genuine recurrent valuation h, not merely a residue model. For h=2 the density lower bound is ≫1/(YlogY) within the exponent progression.

Finally take Y=√N and any R≥1 with R³ log N=o(N^{1/4+δ/2}). Union the weighted exceptional count over all 1≤L≤R, 0≤a<L and both signs. Since ∑_{L≤R} L²=O(R³), at most O(R³ N^{3/4−δ/2}logN) shifts are excluded, uniformly over the translated interval I. Thus for a relative density-one set of C in growing intervals, EVERY progression with modulus ≤N^{1/12+δ/6−η} for any fixed η>0 contains, for both signs, nonsquarefree rows of lower relative natural density ≫1/(√N logN), and each exact valuation h≥2 recurs at density ≫N^{−(h−1)/2}/logN, along that progression. The prime bank may depend on N, but each asserted density is an actual infinite-exponent statement for the selected fixed integer C; K finite and N held fixed in this density. The result also holds on fixed affine congruence progressions of C by the same residue-set preimage argument (delete p dividing the affine step).

Scope: does not cover all integers C or arbitrary exponent progressions with a modulus growing after C is fixed. It gives a stronger measure of square-divisor recurrence than a single witness. No implication that #1102 P fails or that any fixed C has infinitely many squarefree rows.
