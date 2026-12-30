# Reciprocal-summable low-height square-owner corridor and Wilson endpoint jumps

_AI-assisted proof note. Independently checked within the research workflow; not external peer review._

This is a consequence of the physical-fibre bound and a sparse logarithmic square-owner bank. It does not assert that the bank is sparse unconditionally.

Let C be a fixed finite set of distinct nonzero squarefree signed integers, and e≥2 fixed. Choose any bank S of exterior primes p that actually satisfy p^e | n!+c with n<p and c∈C. It may be a subset of the full actual bank. Put u=log p, t=log u, w=t²/u, and
$
 B(T)=\sum_{p\in S,\ t\le T} w.
$
Finite small primes may always be omitted. Assume B(T)=O(T). For every fixed ε>0 define, for sufficiently large x,
$
 L_\epsilon(x)=\frac{x^{1/3}\log x}{(\log\log x)^{1+\epsilon}}.
$
Then the full low-height incidence weight is finite:
$
 \boxed{\sum_{p\in S}\ \sum_{\substack{n<p,\ c\in C,\ p^e\mid n!+c\\
               \log p\le L_\epsilon(n) }}\frac1n<\infty.}\tag{1}
$
Consequently the set of rows n admitting even one such low-height owner in S has convergent reciprocal sum. In particular it has natural density zero, and outside a set of convergent reciprocal sum every exterior e-owner in S of every listed shifted row satisfies
$
 \log p>\frac{n^{1/3}\log n}{(\log\log n)^{1+\epsilon}}.\tag{2}
$
No lower bound on the actual number of square owners is needed.

## Proof

We use the physical factorial-root bound from the earlier owner-bank capacity proof: uniformly in primes p and Y≥2, the number A_p(Y) of physical incidences (n,c) with n≤Y, n<p, c∈C, p^e|n!+c is O_C(Y^{2/3}), with the constant independent of p,e,Y. For completeness, fix c and throw away bounded primes p dividing c. If two consecutive hits n<n+h occur, the monic polynomial P_h(n)−1 vanishes mod p, where P_h(X)=(X+1)⋯(X+h). For h≤H, there are at most h such starting points n in the entire physical interval 1≤n<p because they are distinct residues mod p. Summing over 1≤h≤H, short gaps number O(H²); long gaps in n≤Y number ≤Y/H. Taking H=floor(Y^{1/3}) gives the bound after summing over c. Bounded exceptional primes have finitely many physical rows, so can be omitted.

For fixed large p, the condition u≤L_ε(n) implies
$
 n\ge Y_p:=c_\epsilon\frac{u^3(\log t)^{3+3\epsilon}}{t^3} \tag{3}
$
with a sufficiently small positive constant c_ε. Indeed L_ε is eventually strictly increasing, and at x=c_ε u³(log t)^{3+3ε}/t³ one has log x=3t+O_ε(log t), loglog x=log t+log3+o(1). Hence L_ε(x)/u→3c_ε^{1/3}<1 if c_ε<1/27. For all sufficiently large p the conclusion follows. Dyadic summation of the physical fibre bound yields
$
 \sum_{\substack{n\ge Y_p,\ n<p,\ c\in C\\p^e\mid n!+c}}\frac1n
 \ll_C\sum_{j\ge0}\frac{(2^{j+1}Y_p)^{2/3}}{2^jY_p}
 \ll_C Y_p^{-1/3}
 \ll_{C,\epsilon}\frac{t}{u(\log t)^{1+\epsilon}}
 =\frac{w}{t(\log t)^{1+\epsilon}}.\tag{4}
$
Partial summation with nondecreasing B(T)=O(T) gives
$
 \sum_{p\in S,\ t\ge 2}\frac{w}{t(\log t)^{1+\epsilon}}<\infty,
$
because the endpoint term B(T)/(T(log T)^{1+ε}) tends to zero, and the integral is bounded by a constant times ∫_2^∞ dt/[t(log t)^{1+ε}]. Equations (3)–(4) prove (1). A set E with ∑_{n∈E}1/n finite has density zero: for any cutoff M, # (E∩[M,X])/X≤∑_{n∈E,n≥M}1/n, and then send M→∞.

The proof in fact only requires convergence of the displayed weighted bank sum, not B(T)=O(T). For example a bound B(T)=O(T(log T)^γ) suffices in (1) for any ε>max(γ,0). No asymptotic stationarity of the unweighted bank count V(U)=# {p∈S: log p≤U} is assumed. The bank could have very irregular local spikes.

## Wilson endpoint consequence

Now take C={−1,1}, e=2 and assume n!±1 eventually both nonsquarefree; choose S to cover both families (for each sufficiently large row and each sign, at least one exterior square owner in S). Assume B(T)=O(T). For a prime q>3, Wilson gives q | (q−1)!+1 and q | (q−2)!−1. If q∉S, both endpoint rows have selected square owners p,r∈S strictly larger than q: exterior p>q−1, r>q−2; the only possible primes ≤q in either interval are q itself. These targets are distinct, since
$
 (q−1)!+1=(q−1)((q−2)!−1)+q.
$
A common p² divisor would divide q.

The source primes q∈S have convergent reciprocal sum: for large p, 1/p≪w/t²=1/u; B(T)=O(T) gives ∑w/t²<∞ by partial summation. Thus ignoring q∈S costs only a convergent reciprocal sum. Likewise the set of q for which either endpoint row n=q−1 or n=q−2 possesses a selected owner with log p≤L_ε(n) has convergent reciprocal sum by (1), as 1/q≤1/n. To state the result at q itself rather than n, apply (1) with ε/2; since L_{ε/2}(q−i)/L_ε(q)→∞ for i=1,2, the same conclusion holds for the q threshold. It follows that outside a set E of primes with ∑_{q∈E}1/q<∞,
$
 \boxed{\log p,\log r>\frac{q^{1/3}\log q}{(\log\log q)^{1+\epsilon}}.}\tag{5}
$
In particular both selected endpoint targets satisfy an enormous multiplicative height jump. This is stronger than merely excluding q and p at small additive distance. As the reciprocal sum over all primes diverges, the set of source primes on which (5) holds has divergent reciprocal sum; it is not necessarily a density-one subset of S itself, and we cannot iterate (5) along selected bank edges. The sparse-bank hypothesis and eventual failure are substantive assumptions. No fixed-shift squarefree-infinitude result follows.


## A sharp elementary local root bound and a fixed-coefficient height cutoff

The physical root argument has the following useful explicit local constant. Let R be the number of distinct ratios c'/c with c,c'∈C; omit finitely many primes dividing a shift or a difference of shifts. For any physical interval of length L≥1, the total number A of incidences (n,c) satisfies
$$
 A\le K_R L^{2/3}+O_R(L^{1/3}+1),\qquad
 K_R=\frac{3^{2/3}R^{1/3}}2. \tag{6}
$$
There is at most one label per n. Every consecutive incidence gap h with label change c→c' has P_h(n)≡c'/c mod p. The union of these at most R monic degree-h root conditions permits at most Rh starts for each h, because the physical starts are distinct modulo p. Let G=A−1, and choose H=floor(sqrt(2G/R)). For H≥1, the sum of all gap lengths is at least
$$
 HG-\sum_{h=1}^{H-1}Rh(H-h)
 =HG-\frac R6(H^3-H)
 \ge \frac{2\sqrt 2}{3\sqrt R}G^{3/2}-O_R(G+1).
$$
The sum of the actual gap lengths is at most L. Inverting this inequality (or expanding at G=K_R L^{2/3}) proves (6). The constants are uniform in p,e and interval position. In particular for the two signs C={−1,1}, R=2 and K_2=3^{2/3}2^{-2/3}.

For the Wilson endpoint setting, assume more explicitly limsup_{T→∞} B(T)/T≤C_0<∞, and fix any λ>0. Let E_λ(X) be all prime sources q≤X, q∉S, for which either endpoint row has at least one selected exterior square owner with
$$
 \log p\le\lambda q^{1/3}\log q.
$$
Then
$$
 \limsup_{X\to\infty}
 \frac{\sum_{q\in E_\lambda(X)}1/q}{\log\log X}
 \le \frac{4\pi K_2}{\sqrt3}\,C_0\lambda. \tag{7}
$$
The single source count is upper bounded by its incident edge count. For any fixed large target p with u=log p,t=log u, all these incident edges have q≥Q_p, where Q_p is the unique large positive solution of u=λ Q_p^{1/3}log Q_p. Inverting gives
$$
 Q_p^{-1/3}=(3\lambda+o(1))t/u.
$$
For x≥Q_p, the number of edges from source primes in [Q_p,x] is at most the count of labelled physical factorial incidences in [Q_p−2,x−1]. The mapping sends the plus endpoint to (q−1,1) and the minus endpoint to (q−2,−1); it is injective. Formula (6) therefore bounds this count by K_2(x−Q_p)^{2/3}+O((x−Q_p)^{1/3}+1), with constants independent of Q_p,p,x (the additive change in interval length is absorbed). Extend the edge sum to all q≥Q_p, and use monotone summation or the identity 1/q=∫_q^∞ dx/x². The resulting weight is at most
$$
 \begin{aligned}
 &K_2\int_{Q_p}^{\infty}\frac{(x-Q_p)^{2/3}}{x^2}\,dx
     +O(Q_p^{-2/3}+Q_p^{-1})\\
 &\quad =
 \frac{4\pi K_2}{3\sqrt3} Q_p^{-1/3}
 +O(Q_p^{-2/3}+Q_p^{-1})
 =\left(\frac{4\pi K_2}{\sqrt3}\lambda+o(1)\right)\frac{w}{t}.
 \end{aligned}
$$
The integral uses \(\int_0^\infty y^{2/3}/(1+y)^2\,dy=\Gamma(5/3)\Gamma(1/3)=4\pi/(3\sqrt3)\). The o(1) is for fixed λ as p→∞. Targets of an edge with q≤X necessarily have u≤λ X^{1/3}log X, hence t≤(log X)/3+O(loglog X). Partial summation under the stated bank envelope gives, for large T,
$$
 \sum_{p\in S,t\le T}w/t\le(C_0+o(1))\log T.
$$
Finitely many early targets have finite incidence weight, and all the per-target o(1) errors sum to o(log T) by separating at any sufficiently large fixed t cutoff. Since log T=loglog X+O(1), (7) follows.

Under eventual failure of both signs, every sufficiently large prime q∉S has both distinct selected targets as before. By the classical prime reciprocal asymptotic \(\sum_{q\le X}1/q=\log\log X+O(1)\), formula (7) implies that a lower reciprocal-density proportion at least \(1-(4\pi K_2/\sqrt3)C_0\lambda\) of all prime sources has **both** targets above this fixed-coefficient root scale (if the lower bound is negative, it is vacuous). Further, for any positive function g(q)→∞, the low-edge condition \(\log p\le q^{1/3}\log q/g(q)\) is eventually contained in the low-edge condition for every fixed λ>0. Applying (7) and sending λ↓0 shows that this variable-coefficient low-edge source set has reciprocal-density zero. Thus both targets exceed \(q^{1/3}\log q/g(q)\) on reciprocal-density-one prime sources for every diverging g, even as slowly as desired. The stronger convergence of the actual exceptional reciprocal sum in (5) uses the explicit larger denominator there.

These statements concern only selected actual banks with the given growth envelope, not arbitrary chains inside S. They do not rule out large-height jumps or establish a bank upper bound.


## Natural-density exclusion at the full root scale under a convergent weighted bank

Suppose, more restrictively, \(B(T)/T\to C_0\) for a finite constant \(C_0\). Then for every fixed λ>0, the number of rows n≤X admitting a selected exterior owner with \(\log p\le\lambda n^{1/3}\log n\) is \(o(X)\). This holds without eventual failure assumptions.

To see it, put \(V(U)=\#\{p\in S:\log p\le U\}\) and t=log U. From the eventual monotonicity of \(w=(\log u)^2/u\) and B(T)=O(T), \(V(U)=O(U/t)\). For any fixed D>0, split \(V(U)\) at \(Ue^{-D}\). Its low part is \(O(Ue^{-D}/(t-D))\), while its high part is at most
$$
 \frac{B(t)-B(t-D)}{w(U)}
 =\frac{U}{t^2}o(t)=o(U/t).
$$
First let U→∞, then D→∞. This proves \(V(U)=o(U/\log U)\). Take \(U=\lambda X^{1/3}\log X\); all the specified selected owners have log p≤U, and by the uniform physical root bound their incidence count with n≤X is
$$
 O_C(X^{2/3}V(U))=o(X).
$$
In particular the limsup natural density of rows with any selected owner below the root scale multiplied by a fixed constant is zero; a diagonal choice even permits a bank-dependent factor λ(X)→∞ in this statement. No such convergence of B(T)/T was required for the reciprocal-summability result (1).
