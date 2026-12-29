# Unrestricted-base multiplicity/cofactor tradeoffs for factorial and dyadic powers

Fix a nonzero integer c. For n sufficiently large that |c| divides n!, define N=n!/|c|, s=sgn(c), and S=N+s>0. All prime factors of S exceed n, once n is large enough depending on c: every prime ≤n divides N (for the finitely many primes dividing c use Legendre's formula; elsewhere immediate).

Suppose, with integer B≥2, U≥1 and k≥2,

S=U B^k.

No upper bound on B is imposed besides this actual identity. Put H=max(1,log U) and log^+ t=max(0,log t). There is an absolute constant C (with the lower cutoff for n allowed to depend on c) such that

n ≤ C (log B) H (1+log^+(k/H))²,                                     (1)

and consequently

k ≤ C' H log n (loglog n)².                                           (2)

In particular if q>n is an actual prime owner of exact depth k in n!+c, take B=q and U=(n!+c)/(|c|q^k). Then whenever k/[log n (loglog n)²]→∞,

log U ≫ k/[log n (loglog n)²].

Thus an actual owner with such high depth cannot have a cofactor of bounded log-height on that scale. This extends the fixed polynomial-height one-base logarithmic strategy in [actual-factorial-cofactor-endpoint-log-screen.md](actual-factorial-cofactor-endpoint-log-screen.md) to the unrestricted base/variable depth tradeoff, but is still not an arbitrary depth-two owner exclusion.

## Proof

The exact identity gives B^k−s/U=N/U. As S is odd, B,U are odd, and Legendre gives

v₂(B^k−s/U)=v₂(N)=n−O_c(log n).

The positive rational difference B^{2k}−(1/U)² is nonzero: otherwise B^k U=1, contradicting S→∞. Factoring it into B^k−s/U and B^k+s/U, the second of which is 2-adically integral, shows

v₂(B^{2k}−(1/U)²)≥n−O_c(log n).                                      (3)

Both bases are rational 2-units. If they are multiplicatively independent, use the rational degree-one case of Bugeaud and Laurent, *Minoration effective de la distance p-adique entre puissances de nombres algébriques*, J. Number Theory 61 (1996), 311–342, [Corollary 1](https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf), already stated with explicit normalization in §3 of the linked proof note. For positive rational independent 2-units a_1,a_2, exponents b_1,b_2 ≥1, and assigned logarithmic heights H_i≥max(h(a_i),log 2), it gives

v₂(a_1^{b_1}−a_2^{b_2}) ≪ H_1 H_2 (1+log^+(b_1/H_2+b_2/H_1))².

Take a_1=B, a_2=1/U, b_1=2k, b_2=2, H_1=log B, H_2=H. The logarithmic term is O(1+log^+(k/H)) because B≥2, yielding (1).

If the bases are dependent, there is an integer a≥2 and integers g>0,w such that B=a^g and 1/U=a^w. Indeed the gcd g of the prime exponents of B gives the primitive integer valuation vector, and the valuation vector of 1/U is an integral multiple of this vector. The exponent 2(gk−w) is nonzero; since gk log a≤log S and |w|log a=log U≤log S, its absolute value is O(n log n). As a is odd, the elementary 2-adic lifting-the-exponent identity gives

v₂(B^{2k}−(1/U)²)=v₂(a²−1)+v₂(|gk−w|)
                 ≪ log B+log n.

Together with (3) this forces log B≫n, which implies (1) because H≥1. This includes U=1.

Now k log B≤log S≤O(n log n) with an absolute constant. Insert into (1) and write y=k/H to obtain

y≤C_0 log n (1+log^+ y)².

For y>e, y/(1+log y)² is increasing. Taking y_0=D log n(loglog n)² with sufficiently large absolute D makes y_0/(1+log y_0)²>C_0 log n for all large n. Hence y≤y_0, proving (2).

The constants only use the fixed local prime 2, rational field, and the eventually valid bounds v₂(N)≥n/2 and log S≤2n log n. For an actual exterior owner q, the valuation in raw n!+c equals that in S because q∤|c|. Thus the stated cofactor corollary follows.

## Exact exponent-prime congruences

The same identity imposes a second, elementary local constraint. For every odd prime ℓ≤n with V=v_ℓ(N)>0, B and U are ℓ-units. Raising the identity B^k U≡s mod ℓ^V to ℓ−1 and using Fermat plus LTE gives

v_ℓ(U^{ℓ−1}−1)≥min(V,1+v_ℓ(k)).

Equality is not asserted; use valuation +∞ for U=1. Indeed B^{k(ℓ−1)}≡1 modulo ℓ^{1+v_ℓ(k)}, and s^{ℓ−1}=1. At ℓ=2, if k is even, B^k≡1 modulo 2^{2+v₂(k)} by the odd-base LTE identity, hence

v₂(U−s)≥min(v₂(N),2+v₂(k)).

These are necessary conditions at the prime divisors of the exponent as well as all the other internal primes. They exploit only the actual cofactor equality, not a congruence with a hypothetical cofactor approximant.

For example, an exact exterior owner with U=1 has n!/|c|=q^k−s. If s=−1, k must be odd once N is divisible by four. In both signs, factoring q^{2k}−1 gives v₂(q^{2k}−1)=v₂(N)+1 for large n. Since one of q−1,q+1 has 2-adic depth exactly one, LTE yields log q≥n log 2−O_c(log n), so k≤(log n−1)/log 2+o(1) by Stirling. This special case is also covered by earlier stronger normalized perfect-power exclusions in [factorial-normalized-higher-perfect-powers.md](factorial-normalized-higher-perfect-powers.md); it is not a novelty claim.

## 2-adically deep integers and the dyadic fixed-shift corollary

The mechanism depends only on the ratio of archimedean size to the genuine internal 2-adic depth. More generally fix a nonzero odd integer c_0, let M be a positive even integer tending to infinity, and suppose

S=M+c_0=U B^k>0,     D=v₂(M),     A=log S,
H=max(1,h(|c_0|/U)).

Assume D/log(2A)→∞. Then, uniformly in the integer factorization B≥2, U≥1, k≥2,

k ≪ H (A/D)(1+log^+(A/D))².                                        (4)

To see this, B,U are odd, and B^k−c_0/U=M/U has valuation D. Squaring the two bases yields a nonzero difference of valuation at least D, with the second base |c_0|/U. Nonvanishing follows since S>|c_0| for large M. In the independent case Bugeaud–Laurent gives D≪log B·H(1+log^+(k/H))² as before. For dependent bases write B=a^g, |c_0|/U=a^w, with a odd and g>0,w integers. Now |gk−w| log a≤2A+O_{c_0}(1), so LTE gives D≪log B+log(2A). The assumed deep regime implies log B≫D and hence also the independent-case upper bound on D. Since k log B≤A, we obtain y=k/H≤C(A/D)(1+log^+ y)². Also A/D≥log 2−o(1), since M≥2^D. The increasing function y/(1+log y)² for y>e shows y≪ (A/D)(1+log^+(A/D))²: for bounded A/D the solution is bounded, and for large A/D substitute a sufficiently large constant times the displayed right hand side, as in (2). This proves (4).

In particular, for any fixed nonzero signed dyadic shift c, write e=v₂(|c|), c_0=c/2^e, and for n>e put S=(2^n+c)/2^e. Here M=2^{n−e}, D=n−e and A=(n−e)log 2+o(1). Thus every actual factorization S=U B^k satisfies

k ≪_c 1+log U.

For an actual odd prime q of exact owner depth k in 2^n+c, choose B=q and U=S/q^k. If k→∞ then the cofactor obeys log U≫_c k. This excludes extreme powers with subexponential-in-k cofactors even for unrestricted base height. For k=2 it supplies no generic exclusion, and neither dyadic nor factorial fixed-shift squarefree infinitude follows.

## Scope

The bound is for large multiplicity relative to cofactor size. When k=2 and B is large, (1) and (2) can hold without obstruction. They do not establish fixed-shift squarefree infinitude.
