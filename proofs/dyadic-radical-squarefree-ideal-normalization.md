# Minimal pure-radical normalization of all square factors in an actual dyadic row

*AI-assisted proof note; local argument independently checked internally.* This extends the individual pure-p normalization to all rational square factors simultaneously, with an exact minimal degree. It concerns squarefreeness of an ideal in a varying number field, not squarefreeness of the original integer, and is not a proof of fixed-shift squarefree infinitude.

## Theorem

Let N>=1 with gcd(2^N+1,N)=1, put A=2^N+1=prod_q q^(h_q), and take an odd integer D>=1 with gcd(D,N)=1. (For example N=2^s r with odd prime r>2^{2^s}+1 has gcd(A,N)=1, since p=r gives 2^N+1≡2^{2^s}+1 mod r by Fermat.) Let L_D=Q(theta), theta=2^(1/D), and f_D=1+theta^N. The degree of L_D is exactly D by Eisenstein at2, and Norm f_D=A by the product over all Dth roots of unity and gcd(D,N)=1, D odd.

For each q|A, put a=v_q(D), h=h_q. Exactly 1+min(a,h-1) distinct primes of L_D over q divide (f_D), all of residue degree1. Their positive valuations are
h-min(a,h-1), followed by min(a,h-1) copies of 1.
In particular
N_Q(rad(f_D))=prod_{q|A} q^[1+min(v_q(D),h_q-1)],
A/N_Q(rad(f_D))=prod_{q|A} q^max(0,h_q-1-v_q(D))
= (A/rad(A))/gcd(A/rad(A),D).

Here rad(f_D) denotes the radical of the principal integral ideal (f_D), i.e. the product of its distinct prime ideals; N_Q is absolute ideal norm. Consequently (f_D) is squarefree in the maximal ring of integers of L_D if and only if
A/rad(A) divides D.
The minimal radical degree achieving this is thus exactly A/rad(A), an odd integer coprime to N by the assumption. In particular, an isolated exact exponent-two owner p (all other factors ordinary) has minimal normalizing degree p: in that pure-p field, p's square factor is exactly two distinct degree-one ideal factors of multiplicity 1.

## Local reduction to a prime-power radical

Fix q|A, q odd, q does not divide N. Write D=q^a m, gcd(m,q)=1. In the subfield Q(lambda), lambda=theta^(q^a), lambda^m=2. At q this polynomial is separable modulo q since q∤2m. Any prime in L_D dividing f_D must have theta^N=-1 in its residue field, so lambda^N=-1 (q^a odd). The equations X^m=2 and X^N=-1 over the residue field have exactly one common root in F_q, because gcd(m,N)=1: choose integers u,v with um+vN=1, then root is 2^u(-1)^v, and it satisfies both equations using 2^N=-1 and m odd. Hensel lifts this into the unique selected degree-one branch of Q_q(lambda), with lambda in Q_q and lambda^m=2; no other local branch of lambda can contribute to f_D.

Moreover v_q(lambda^N+1)=h, by LTE on (lambda^N)^m+1=2^N+1 since q∤m. The residue order of lambda divides 2N (and does not divide N), and q∤N, so LTE also gives v_q(lambda^(q-1)-1)=h: compare valuations of lambda^(2N)-1 and lambda^(q-1)-1 by their integer multiples of the common residue order. As usual the Teichmuller factor of this q-adic unit has all q^e-th roots in Q_q, while its principal-unit logarithm has valuation h. Thus lambda has q^c-th roots in Q_q for c<=h-1. Its q^c-th root u reduces to the same residue as lambda (q^c power acts identically on F_q), and v_q(u^N+1)=h-c by LTE.

The contributing local factors therefore reduce exactly to X^(q^a)-lambda over Q_q, all other m branches of the number field having f_D unit.

## Case a<=h-1

Choose u in Q_q with u^(q^a)=lambda. Every root of X^(q^a)-lambda is u times a q^a-th root of unity. Its irreducible local factors correspond to primitive roots of order q^k, 0<=k<=a; their fields are Q_q(zeta_{q^k}), since u is already in Q_q. Each has residue degree1. At k=0, f_D=1+u^N has valuation h-a. At k>=1, a root theta=u zeta_{q^k}^c with c prime to q gives
f_D=(1+u^N)+u^N(zeta_{q^k}^{cN}-1).
In the cyclotomic field the first term has normalized valuation phi(q^k)(h-a)>=phi(q^k)>=2 (q odd), while the second has valuation1 because q∤N c. Hence f_D has valuation1. This yields a+1 primes, the first residual depth h-a, and the asserted formula.

## Case a>=h-1 (including equality)

Put b=a-(h-1)>=0. Choose u in Q_q with u^(q^(h-1))=lambda; thus v_q(u^N+1)=1. Over Q_q the equation X^(q^a)=lambda factors into branches X^(q^b)=u xi as xi ranges over q^(h-1)-th roots of unity; group these branches by primitive order q^k, 0<=k<=h-1. A root theta of a branch contains xi=theta^(q^b)/u in its field, so the base K_k=Q_q(xi) is cyclotomic of degree phi(q^k), or Q_q for k=0. The element f=1+theta^N satisfies
(f-1)^(q^b)=(u xi)^N.
Its monic polynomial over K_k, (X-1)^(q^b)-(u xi)^N, is Eisenstein for b>=1. Indeed all intermediate binomial coefficients are divisible by q; the constant is -1-(u xi)^N of normalized valuation1: for k=0 this is v_q(1+u^N)=1, and for k>=1 split it as (1+u^N)+u^N(xi^N-1), with respective normalized valuations phi(q^k)>=2 and 1. Therefore [K_k(f):K_k]=q^b, f is a uniformizer, and residue degree1. Since theta satisfies X^(q^b)=u xi and f is a polynomial in theta, K_k(theta)=K_k(f), so this is the full branch degree and valuation. When b=0 the same constant-term argument directly gives valuation1 in K_k. The primitive xi of each order are conjugate over Q_q; all their associated theta roots form one branch because the relative polynomial has the full degree q^b. Equivalently the branch degrees q^b phi(q^k), summed over k=0,...,h-1, equal q^a, so there are exactly h branches and no others. All have residue degree1 and f_D valuation1. This completes the theorem.

No prime not dividing A occurs in (f_D) by its norm. The formulas for the radical ideal and its norm follow by multiplying the local counts. Minimal D exactly A/rad(A) now follows because positivity of each depth requires a>=h-1. Since A is odd and coprime to N, this minimal D satisfies the standing assumptions.

## Interpretation and limits

The theorem completely tracks every native actual square multiplicity through pure-radical normalization, even when several q owners occur. Taking D to include more prime factors than needed cannot create new squarefreeness obstruction among f_D valuations. The ideal version of squarefreeness is thus achievable after adjoining a radical of degree exactly the multiplicative defect A/rad(A), not an arbitrary uncontrolled extension. Nevertheless this degree depends on the unknown actual rational factorization; obtaining infinitely many D=1 is exactly the original unresolved problem. Norm of a squarefree ideal need not be squarefree because distinct degree-one prime branches may have the same rational residue prime, precisely as in the singleton owner case. No implication excluding p^2 divides A or proving infinitely many squarefree A is claimed.


## Exact quotient ring and the different at minimal degree

Write \(m_q=\min(v_q(D),h_q-1)\). The remaining depth \(h_q-m_q>1\), if any, occurs in the unramified \(k=0\) branch, whose local field is \(\mathbb Q_q\). All other contributing primes have residue degree one and valuation one. By the Chinese remainder theorem and this local calculation,
\[
 \mathcal O_{L_D}/(f_D)\ \cong\
 \prod_{q\mid A}\bigl(\mathbb Z/q^{h_q-m_q}\mathbb Z
                   \times(\mathbb F_q)^{m_q}\bigr).
\]
When \(h_q-m_q=1\) the displayed first component is also \(\mathbb F_q\), regardless of whether its branch is ramified. The natural map \(\mathbb Z/A\mathbb Z\to \mathcal O_{L_D}/(f_D)\) is the diagonal residue map on these factors, since its restriction to integers is the usual map to each prime-power quotient. Its image has order \(\prod_q q^{h_q-m_q}=A/\gcd(D,A/\mathrm{rad}(A))\), and both finite additive kernel and cokernel have cardinality \(\gcd(D,A/\mathrm{rad}(A))\). Equivalently \((f_D)\cap\mathbb Z\) is the ideal generated by \(A/\gcd(D,A/\mathrm{rad}(A))\).

At the minimal degree \(D=A/\mathrm{rad}(A)\), one has \(a=h_q-1\) for every \(q\mid A\), so the local factors are precisely the cyclotomic fields \(K_k\), \(0\le k\le h_q-1\), all with residue degree 1, the first unramified and the other \(h_q-1\) ramified. Denote the different of \(L_D/\mathbb Q\) by \(\mathfrak D\). Since \((f_D)\) is squarefree, its ideal gcd with \(\mathfrak D\) is exactly the product of those contributing ramified prime ideals. Its absolute norm is \(\prod_q q^{h_q-1}=D\); the complementary ideal coprime to \(\mathfrak D\) has absolute norm \(\mathrm{rad}(A)\). This isolates the original multiplicative defect exactly as the ramified part of the minimally normalized ideal, rather than making the original rational integer squarefree.
