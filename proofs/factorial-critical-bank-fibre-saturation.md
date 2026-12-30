# Actual factorial fibre saturation at critical weighted owner inventory

30 December 2026. Companion to the [elementary harmonic owner-bank criterion](factorial-harmonic-owner-bank-capacity.md). Conditional structural necessity, not a fixed-shift squarefree proof.

Fix a nonempty finite menu of K distinct nonzero signed squarefree shifts, exponent e≥2. As before choose n0 sufficiently large so every actual owner p^e is exterior p>n and at a given p,n at most one shift label occurs. Let I_p denote the set of physical labelled indices of prime p, W their union bank. For p large u=log p, t=log u, w=t²/u. Write B(T)=sum_{p∈W,t≤T} w_p, omitting finite t≤0 as before, and C=limsup B(T)/T. Assume every menu shift is eventually non-e-free and C finite.

For any fixed 1<a<b<3 and δ>0, define sparse-on-annulus bank
E_{a,b,δ}={p∈W : # (I_p∩[u^a,u^b]) ≤ u^(a−1−δ)}.
Define d_{a,b}=((b−1)^2−(a−1)^2)/(2e)>0. Then
limsup_{T→∞} (1/T) Σ_{p∈E, t≤T} w_p ≤ (3/d_{a,b}) [ (2−log3) C/e−K ].
In particular at critical C=Ke/(2−log3), weighted almost every prime (weight w/T, or equivalently relative to B(T) since B(T)/T→C>0) has more than (log p)^(a−1−δ) actual labelled factorial hits in EVERY prescribed fixed middle log-annulus [ (log p)^a,(log p)^b ]. Combining finitely many such annuli holds by finite union. For every fixed 0<epsilon<2, choose a=3−epsilon/2, b=3−epsilon/4, δ=epsilon/2. Then weighted almost all primes at critical C have > (log p)^(2−epsilon) actual factorial hits. In particular a bank dominated by isolated owners cannot have critical size under eventual all-bad rows.

Proof. The audited earlier harmonic criterion gives uniformly in X for each actual large prime,
H_p(X)=Σ_{n∈I_p,n≤X}1/n≤(F_x(t)/(2e)+η(p)) w_p,
x=log X, F_x(t)=(min(x/t,3)−1)_+², η(p)→0. Its proof was by exact common-rational-gap bands on local windows [N,rN], with local count ((r−1)(1−alpha)+o)N log(rN)/(eu), alpha=log u/log(rN), integrating weighted 1/N as geometric windows over log n∈[log u,3log u]. Endpoints were handled by spacing and dyadic root count; all fixed-menu constants uniform. The identical proof restricted to n∉[u^a,u^b] gives full outside-annulus bound
Σ_{n∈I_p,n∉[u^a,u^b]}1/n ≤ (2/e−d_{a,b}+o(1))w_p.
For clarity: on any compact interval of log n/t inside (1,3), use r=1+eta fixed, geometric sum of (r−1)(log(rN)−t)/(eu)+o(t/u)+1/N, giving factor (r−1)/log r times integral of (s−t)/(eu). For outside-annulus sum retain only windows meeting log n∈(-infty,a t)∪(b t,infty); at each internal boundary one crossing window contributes O_r(t/u)=o(w_p), while trimmed endpoint regions [t−O(log t),(1+eps)t] and [(3−eps)t,3t] contribute O(eps w_p)+o(w_p), n>u³ gives O(1/u). Send eps→0,r→1 after u; integral outside [a t,b t] is total 2w_p/e minus d_{a,b}w_p. This argument is uniform for fixed a,b,menu,e.

For p∈E, inside-annulus harmonic mass at most count/u^a ≤u^(−1−δ)=o(w_p). Hence its full harmonic mass ≤(2/e−d_{a,b}+o(1))w_p. If t≤x/3 then F_x(t)=4, so at those primes p∈E the general truncated allowance improves by d_{a,b}w_p, uniformly up to an o(w_p) error. For other primes use general truncated allowance.

For X large, actual total bad labelled harmonic count is Kx+O(1), and is bounded by sum of H_p(X) over actual owners with log p≤U_X=(1/e)log(X!+C0), C0=max|shift|. Main kernel integral can include all W with t≤x, increasing bound. Subtract sparse deficit for all E-primes t≤x/3, even those not owning rows≤X: if absent their H_p(X)=0, and the improved nonnegative full allowance still bounds it (2/e−d>0). All such primes satisfy log p≤exp(x/3)≤U_X for X large, so indeed are included in the covering-bank truncation. Uniform o(w) error summed over log p≤U_X is o(x) because C finite, B(log U_X)=O(x), finite small p separately. Thus
Kx+O(1) ≤ (1/(2e))∫_0^x F_x(t)dB(t) − d_{a,b}Σ_{p∈E,t≤x/3} w_p + o(x).
The audited Abel estimate gives limsup of main integral divided by 2ex at most (2−log3)C/e (for every eps>0 bound by C+eps then send eps→0). Rearrange, choose x=3T, and take limsup to obtain theorem. At critical C the right side zero, and earlier critical rigidity B(T)/T→C establishes relative weighted negligible exceptions.

This gives actual repeated-owner arithmetic required for a hypothetical extremal-size bank, not merely cardinal lower bound. It still cannot rule out an actual bank with C larger than threshold, nor establish a generic upper bound on fibre hit count below u^(2−epsilon). No claim of actual all-bad or finite critical C.
