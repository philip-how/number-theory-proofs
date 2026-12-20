# Factorial collisions in prime progressions and at exact mirrors

*AI-assisted proof note. The results concern one prime dividing two specified rows; they do not rule out isolated square divisors and do not settle the shifted-factorial case of Erdős #1102.*

**Theorem.** Fix a prime \(\ell\), an exponent \(k\ge1\), a reduced class \(a\bmod\ell^k\), and a finite set \(C\) of nonzero integer shifts prime to \(\ell\). For each fixed \(H\ge\ell\), there is a family of primes of natural density at least \(\varphi(\ell^k)^{-1}\exp(-O_{\ell,C}(H^2))\) among all primes, with \(p\equiv a\bmod\ell^k\) such that no \(2\le n<m<p\) and \(c,d\in C\) have both \(p\mid n!+c\) and \(p\mid m!+d\) if either
\[
 \ell\le m-n\le H,\qquad\text{or}\qquad
 \ell\le |n+m-(p-1)|\le H.
\]
For a constant \(\delta>0\) depending on the fixed data, infinitely many primes in the progression satisfy both conclusions with \(H=\lfloor\delta\sqrt{\log\log p/\log\log\log p}\rfloor\).

In particular, in the class \(3\bmod4\) and for the two unit shifts, the off-reflection theorem covers every \(1\le |n+m-(p-1)|\le H\): the first offset is excluded directly. On the exact mirror \(n=(p-1)/2-u\), \(m=(p-1)/2+u\), for **all** sufficiently large \(p\equiv3\bmod4\), \(r\ge2\) fixed and \(\epsilon>0\) fixed, simultaneous divisibility by \(p^r\) is impossible for
\[
 1\le u\le (r-\epsilon)\frac{\log p}{\log\log p}.
\]
This last statement also holds for arbitrary nonzero integer \(c,d\) with \(|cd|+1<p\).

## 1. A polynomial obstruction away from the exact mirror

Put \(h=m-n\), \(\sigma=n+m-(p-1)\), and \(s=|\sigma|\). Wilson's theorem gives \(n!(p-1-n)!\equiv(-1)^{n+1}\pmod p\). If the two contacts occur, with arbitrary \(p\)-unit integer shifts \(c,d\), the product of the \(s\) factors between \(m\) and \(p-1-n\) can therefore be written in terms of \(cd\). The doubled factors, in increasing order and represented using \(2j-p\), are \(h+2i-s-1\) for \(1\le i\le s\), on either side of the reflection. Write
\[
 T_s(X)=\prod_{i=1}^{s}(X+2i-s-1).
\]
The resulting congruences are
\[
 \begin{cases}
  2^s cd\equiv(-1)^{n+1}T_s(h)\pmod p&(\sigma>0),\\
  cd T_s(h)\equiv(-1)^{n+1}2^s\pmod p&(\sigma<0).
 \end{cases}
\]
Thus for unit shifts \(h\) has to be a root of one of \(P_{s,\pm}=T_s\pm2^s\) modulo \(p\). When \(s=1\), \(h\) is odd and \(0<h<p\), so \(h\equiv\pm2\pmod p\) forces \(h=p-2\). For \(\sigma=1\) this gives \(n=1\); for \(\sigma=-1\) it gives \(n=0\). Neither is in the theorem. This excludes both first offsets at every prime, not just in the certified family.

The equations also give a simple pointwise test for growing shifts and offsets: if the sum of the absolute values on the two sides is less than \(p\), the congruence is an integer equality. The factors forming \(T_s(h)\) are odd because \(h\equiv s\bmod2\). For \(\sigma>0\) parity forbids equality. For \(\sigma<0\), equality forces \(|T_s(h)|=1\), impossible except \(s=h=1\); indeed, \(s\) distinct odd factors of mean \(h>0\) cannot all be in \(\{-1,1\}\) otherwise. This additional observation does not restrict the offsets and gaps in the certified-prime theorem.

## 2. Prescribing a prime progression

Use the [earlier ramified Frobenius construction](factorial-prime-power-images-and-profinite-contacts.md#global-collision-gaps-from-a-ramified-frobenius-lift). In the off-reflection equations set \(F_s(T)=\prod_{j=1}^s(T+j)\) and substitute \(T=(h-s-1)/2\), so \(T_s(h)=2^s F_s(T)\). The target for \(F_s\) is one of \(\pm cd,\pm1/(cd)\). For the ordinary gap \(s=m-n\), cancellation gives \(F_s(n)\equiv d/c\pmod p\). Thus use the finite list \(F_s-t\) for these targets, with \(\ell\le s\le H\).

All targets \(t\) are units at \(\ell\). Every root is integral at \(\ell\), and no root reduces to a point of \(\mathbb F_\ell\), since a run of at least \(\ell\) consecutive factors gives zero at every such point. In the compositum of the splitting fields and \(\mathbb Q(\zeta_{\ell^k})\), take a lift of the \(\ell\)-power residue Frobenius at a place above \(\ell\). Any such lift moves every root. The restriction of the inertia group onto \(\operatorname{Gal}(\mathbb Q_\ell(\zeta_{\ell^k})/\mathbb Q_\ell)\) is surjective because that cyclotomic extension is totally ramified. Therefore adjust the lift by inertia to make its cyclotomic action \(\zeta_{\ell^k}\mapsto\zeta_{\ell^k}^{\,a}\). This adjustment does not change its residue action, so it still fixes no root. The classical [Chebotarev density theorem](https://arxiv.org/abs/1803.02823) gives positive natural density for this conjugacy class. Outside the finite set of bad reductions and denominators, a linear root modulo \(p\) would be a fixed point of Frobenius on the roots, a contradiction.

The density bound also survives the inertia adjustment. To see this, put \(s=q\ell+b\), \(0\le b<\ell\). Over \(\mathbb F_\ell\),
\[
 F_s=(X^\ell-X)^q\prod_{j=1}^{b}(X+j).
\]
If \(b>0\), the numerator of \(F_s'/F_s\) over the denominator \(X^\ell-X\) is a nonzero polynomial of degree at most \(\ell-1\): the residues at its \(b\) selected poles are \(q+1\) and at the other poles \(q\). A root of \(F_s-t\) lies away from these poles; its multiplicity is at most \(\ell\), since the derivative vanishes to order at least one less than that multiplicity. If \(b=0\), pull the \(\ell^{v_\ell(q)}\)-th power out of \(F_s-t\); the remaining polynomial has simple roots for \(t\ne0\). Let \(L_s\) be these multiplicity bounds. Summing them gives \(\sum_{s\le H}L_s=O_\ell(H\log(H+2))\); in the divisible case, group \(q\) by its \(\ell\)-adic valuation.

The distinct characteristic-zero roots at gap \(s\) reducing to any one residue number at most \(L_s\). A root in an orbit of size \(j\) under our chosen Frobenius lift reduces into \(\mathbb F_{\ell^j}\). Splitting the cycles at length \(D=\lfloor\log H/(4\log\ell)\rfloor\), the number of cycles at gap \(s\) is \(O_\ell(s/D+L_s\ell^D)\) for large \(H\). Consequently their sum over the fixed target menu is \(O_{\ell,C}(H^2/\log H)\). For a permutation of at most \(s\) points with \(v\) cycles, its symmetric-group centralizer has order at most \(\exp(O(s))v!\): if \(a_j\) cycles have length \(j\), the exact order is \(\prod_j j^{a_j}a_j!\). The Galois group embeds into the product of these permutation groups and the cyclotomic group. Multiplying centralizer bounds yields order at most \(\varphi(\ell^k)\exp(O_{\ell,C}(H^2))\) for the centralizer of our chosen lift. Its Chebotarev class has density equal to the reciprocal, proving the stated bound.

For the growing version, adjoin the quadratic field whose radicand is the squarefree product of \(2,\ell\) and all bad primes, and adjoin \(\zeta_q\) for a prime \(H+\ell<q<2(H+\ell)\). Here the bad primes are those dividing the denominators or the nonzero discriminants of the squarefree monic models. The same Frobenius lift still has the prescribed action on \(\zeta_{\ell^k}\) and acts by the \(\ell\)-power on \(\zeta_q\), where inertia is trivial. Thus an unramified representative \(p\) satisfies \(p\equiv\ell\pmod q\), implying \(p>H\) since \(p\ne\ell\).

For detail on the size bounds, put \(t=B/A\) with \(A,B\) fixed coprime integers and use the monic model \(\prod_j(Y+Aj)-A^{s-1}B\), followed by taking its squarefree part. Each root has size \(O_C(s+1)\): a root of \(F_s-t\) must lie within \(\max(1,|t|)\) of one of \(-1,\ldots,-s\), by taking the product of the distances. Each discriminant therefore has logarithmic size \(O_C(s^2\log(s+2))\). The degree of the full compositum is at most a fixed factor times \(q\) times the product of \(s!\) over the list, so its log degree is \(O_C(H^2\log(H+2))\). Its log root discriminant is polynomially bounded in \(H\): each splitting field is a compositum of at most \(s\) conjugate root fields, each with discriminant bounded by the monic-model discriminant, and root discriminants are submultiplicative in composita. The auxiliary fields preserve this bound. The [Lagarias–Montgomery–Odlyzko least-prime bound](https://arxiv.org/abs/1807.00508) gives \(p\le2|D_K|^{O(1)}\), hence \(\log\log p=O_{\ell,k,C}(H^2\log H)\). Inversion and \(p>H\) give the asserted growing subsequence.

The same proof also works in an arbitrary fixed reduced progression \(p\equiv b\bmod N\), if the lower gap cutoff may depend on \(b,N,C\). Choose an auxiliary prime \(\ell\equiv b\bmod N\) avoiding \(N\) and all shifts, by Dirichlet's theorem, and adjoin \(\zeta_N\). Its action is automatically the \(\ell\)-power, since it is unramified at \(\ell\). The cutoff is then \(\ell\); a universal cutoff of two in an arbitrary progression is not claimed.

### A concrete certificate for the unit shifts

Take \(p_0=1863683\). For each \(2\le s\le14\), neither \(P_{s,+}\) nor \(P_{s,-}\) has a root modulo \(p_0\). Each polynomial also has squarefree reduction, after replacing \(P_{4,+}=(X^2-5)^2\) by \(X^2-5\). Both assertions can be checked by the short verifier below. In a separate direct check every residue modulo \(p_0\) was scanned.

For \(p_0=1863683\equiv3\bmod4\), the polynomials \(T_s\pm2^s\) have no roots modulo \(p_0\) for every \(2\le s\le14\), and have squarefree reduction after replacing \(T_4+16=(X^2-5)^2\) by \(X^2-5\). This finite example was also independently checked by scanning every residue modulo \(p_0\). It illustrates the theorem; the argument above supplies arbitrary fixed \(H\) without searching for an example.

```python
# SageMath. All operations below are exact.
from math import isqrt
p = 1863683
assert p % 4 == 3 and all(p % q for q in range(2, isqrt(p) + 1))
R = PolynomialRing(GF(p), "x")
x = R.gen()

def powmod(a, e, f):
    b = R.one()
    while e:
        if e & 1:
            b = (b*a) % f
        a = (a*a) % f
        e //= 2
    return b

for s in range(2, 15):
    T = R.one()
    for j in range(1, s+1):
        T *= (x + 2*j - s - 1)
    for sign in [-1, 1]:
        f = T + sign * 2**s
        if s == 4 and sign == 1:
            assert f == (x*x - 5)**2
            f = x*x - 5
        assert f.gcd(f.derivative()).degree() == 0
        assert f.gcd(powmod(x, p, f) - x).degree() == 0
```

## 3. Exact mirrors at higher prime powers

Set \(M=(p-1)/2\) and \(A=(2u-1)!!\). Wilson at the exact mirror gives \(cd\equiv(-1)^{M-u+1}\pmod p\), which, by \(|cd|+1<p\), forces \(cd=(-1)^u\) when \(p\equiv3\bmod4\). Therefore \(c,d\) are units over the integers. The product of the \(2u\) factors between the rows is
\[
 \frac{(M+u)!}{(M-u)!}=\frac{(-1)^u A^2}{4^u}
       \prod_{i=1}^u\left(1-\frac{p^2}{(2i-1)^2}\right).
\]
If both contacts have depth \(r\), it follows that
\[
 A\equiv\pm2^u\sum_{j=0}^J C_j p^{2j}\pmod{p^r},\qquad
 J=\left\lfloor\frac{r-1}{2}\right\rfloor,\qquad
 C_j=[z^j]\prod_{i=1}^u(1-z/(2i-1)^2)^{-1/2}.
\]
Here we take the square root with constant coefficient one and use the fact that the only square roots of one modulo an odd prime power are \(1,-1\).

The common denominator \(4^J\operatorname{lcm}(1,3,\dots,2u-1)^{2J}\) is coprime to \(p\), and has logarithm \(O_r(u)\). Also \(0<C_j\le\binom{u+j-1}{j}\), and \(\log A=u\log(2u)-u+O(\log(u+1))\). Clearing the denominator in the congruence gives an integer of absolute value less than \(p^r\) in the stated range: the left part has size at most \(p^{r-\epsilon+o(1)}\) and the right part at most \(p^{r-1+o(1)}\). Thus the congruence must be a rational identity.

If \(J=0\) this identity is impossible by parity. If \(J\ge1\) and \(u>2J\), take a prime \(q\) strictly between \(u\) and \(2u\). The only denominator \(2i-1\) divisible by \(q\) is \(q\) itself. In the expansion of \(C_j\) the only term with the minimum \(q\)-adic valuation is the term taking the whole degree \(j\) at this factor; its coefficient \(\binom{2j}{j}/4^j\) is a \(q\)-adic unit since \(q>2J\). Thus \(v_q(C_j)=-2j\). On the right the unique lowest valuation is at \(j=J\), giving a negative valuation for the whole expression, unlike the integer \(A\). When \(u\le2J\), the finite possibilities for \(u\) are disposed of by the positive leading term \(C_Jp^{2J}\) as \(p\) tends to infinity.

For a slightly sharper elementary radius, fix \(\kappa>0\). The same argument covers
\[
 1\le u\le
 \frac{r\log p}{\log\log p-\log\log\log p+\log(2r)-1+4J+\kappa}
\]
for all sufficiently large \(p\), since the logarithm of the odd least common multiple is \((2+o(1))u\) by the prime number theorem, and the strict slack \(\kappa\) keeps the cleared left part below \(p^r\). For \(r=2\) this is the familiar factorization of \(A^2-4^u\) used in the [midpoint square budget](factorial-midpoint-square-valuation-budget.md). The argument above treats each larger fixed \(r\) by using the exact paired factors before Taylor expansion. The [earlier global mirrored spacing result](factorial-global-mirrored-square-spacing.md) has a different condition: it controls two rows that each have an exact-mirror square partner, not the single off-reflection pair in the first theorem.
