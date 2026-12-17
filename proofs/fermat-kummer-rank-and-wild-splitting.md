# Prime-rank witnesses in split-at-\(q\) Kummer extensions

*AI-assisted. This assembles standard local Kummer ingredients into an explicit prime-rank test. It does not exclude an unrestricted Wieferich witness.*

Let \(q\) be odd, \(r\ge j\ge1\), \(K=\mathbb Q(\zeta_{q^r})\), and \(R=\mathbb Z/q^j\mathbb Z\). Choose distinct rational primes \(\ell_1,\ldots,\ell_k\), possibly including \(q\). For \(u\in R^k\), let \(a_u=\prod_i\ell_i^{u_i}\), interpreted as a radical class. Define
\[
 \Lambda(u)=\left(v_q(a_u),\
 \frac1q\log_q\!\left(a_u/q^{v_q(a_u)}\right)\right)\pmod{q^j}.
\]
Here the \(q\)-adic logarithm ignores the root-of-unity part of a unit. The two coordinates identify \(\mathbb Q_q^\times/(\mathbb Q_q^\times)^{q^j}\) with \(R^2\), by the valuation and the logarithm isomorphism \(1+q\mathbb Z_q\longrightarrow q\mathbb Z_q\).

For a submodule \(W\subset R^k\), put \(L_W=K(a_u^{1/q^j}:u\in W)\). Then:

1. \([L_W:K]=|W|\), and the local extension at the unique prime of \(K\) over \(q\) is totally ramified, of degree \(|\Lambda(W)|\). In particular that prime splits completely in \(L_W\) precisely when \(W\subseteq\ker\Lambda\). The largest such intermediate field is \(L_{\ker\Lambda}\).
2. At a prime over \(\ell_i\ne q\), the tame ramification index \(e_i\) is the size of the image of the coordinate \(u_i\) on \(W\). The relative discriminant exponent at every prime over \(\ell_i\) is \(|W|(1-1/e_i)\). Primes outside the radicands and \(q\) are unramified.
3. At a rational prime \(p\nmid q\prod_i\ell_i\) with \(p\equiv1\bmod q^r\), fix one prime of \(K\) over \(p\) to identify the \(q^j\)-th roots of unity in the residue field. Define the character \(\tau_p\) on radical classes by
\[
 a_u^{(p-1)/q^j}\equiv\zeta_{q^j}^{\,\tau_p(u)}\pmod p.
\]
Then \(p\) splits completely in \(L_{\ker\Lambda}\) if and only if \(\tau_p\) is in the \(R\)-span of the two rows of \(\Lambda\). Changing the chosen prime over \(p\) multiplies \(\tau_p\) by a unit of \(R\), so alignment is independent of this choice. For fixed \(q,r,j\) and radicands, Chebotarev gives relative prime density \(1/|\ker\Lambda|\) for this alignment among primes \(p\equiv1\bmod q^r\).

## Proof

For \(F=\mathbb Q_q\) or \(\mathbb Q\), its cyclotomic extension \(E=F(\zeta_{q^r})\) does not turn a non-\(q\)-th power of \(F\) into a \(q\)-th power. Indeed, if \(c^q=a\in F\) and the degree \(d=[F(c):F]\) is less than \(q\), then \(\operatorname{Norm}(c)^q=a^d\); coprimality forces \(a\in F^{\times q}\). In the other case a root generates a field of degree \(q\) that cannot be normal over \(F\): normality supplies \(\zeta_q\), of degree \(q-1\) over \(F\). Every subfield of the abelian extension \(E/F\) is normal. The injection on \(q^j\)-th power classes follows by induction. If \(c^{q^j}=a=b^q\) over \(E\), with \(b\in F\) by the first step, then \(b/c^{q^{j-1}}\in\mu_q\); absorb that root of unity by a \(q^{j-1}\)-st power from \(\mu_{q^j}\), and apply the induction to \(b\).

The distinct rational prime classes are independent by their valuations in \(\mathbb Q\); the injection and Kummer duality yield degree \(|W|\). The analogous local injection identifies the local radical group with \(\Lambda(W)\), so the local Galois group over \(K_q\) has size \(|\Lambda(W)|\). It is conjugated by a cyclotomic lift through multiplication by the cyclotomic character: the radicands are rational and the Kummer pairing is in \(\mu_{q^j}\). Choose a lift whose cyclotomic character differs from 1 modulo \(q\). Its commutators with the local relative Galois group exhaust that group, since the difference from 1 is a unit in \(R\). The unramified quotient of the Galois group over \(\mathbb Q_q\) is cyclic, so the relative group lies in inertia. The cyclotomic base is itself totally ramified. This proves the claim at \(q\).

At \(\ell_i\ne q\), pass to the maximal unramified local extension. All units are \(q^j\)-th powers there by the residue field and Hensel's lemma; only the valuation class remains. This gives the stated tame inertia. At other finite primes away from \(q\) there is no valuation class. The discriminant exponent follows from the tame local different \(e_i-1\) and the decomposition degree formula.

The displayed power-residue character is the Kummer Frobenius pairing. It is zero on \(\ker\Lambda\) precisely when it descends to \(\Lambda(R^k)\), equivalently when it is in the row span of \(\Lambda\): this is the annihilator identity for matrices over \(R\), immediate after diagonalizing by Smith normal form. Chebotarev on the full Galois extension over \(\mathbb Q\) counts the annihilator inside the subgroup trivial on \(K\); it is stable under conjugation and has index \(|\ker\Lambda|\).

For example, the absolute root discriminant of the maximal \(q\)-split field is exactly
\[
 q^{\,r-1/(q-1)}\prod_{\ell_i\ne q}\ell_i^{\,1-1/e_i},
\]
with \(e_i\) evaluated on \(\ker\Lambda\). This uses the cyclotomic base discriminant and has no wild relative contribution at \(q\).

## The base-2 rank test

Take the basis \(2,q\) and put \(w=v_q(2^{q-1}-1)\), \(e=\min(j,w-1)\). The maximal \(q\)-split field is exactly \(K(2^{1/q^e})\). If \(s=v_q(p-1)\) and \(a=v_q(\operatorname{ord}_p2)\) for \(p\equiv1\bmod q^r\), the \(q\)-adic valuation of the base-2 entry of \(\tau_p\), truncated at \(j\), is \(\min(j,s-a)\). Indeed \(2^{(p-1)/q^j}\) has order \(q^{\max(0,j-s+a)}\). Consequently
\[
 p\text{ splits in }K(2^{1/q^e})\quad\Longleftrightarrow\quad s-a\ge e.
\]
With additional rational bases, \(s-a\ge e\) is still necessary for alignment if the basis contains 2, but is not generally sufficient. For an exact rank \(2^{b+1}q^a\) of an actual primitive Fermat-layer prime, \(s-a=v_q((p-1)/(2^{b+1}q^a))\). Thus at a Wieferich parent \(q\), a child whose residual index is prime to \(q\) does not split in the degree-\(q\) radical direction, even though that direction is split at \(q\) itself. This is a restriction at the **tame** place \(p\) of a field defined using \(q\). It gives no implication about whether \(2^{p-1}\equiv1\bmod p^2\) at the **wild** place of the different field defined using \(p\).

The single-radical local ingredients and broader explicit conductor calculations are classical; see [Ichimura, §3](https://doi.org/10.2206/kyushujm.79.257) and [Viviani, §5](https://doi.org/10.5802/jtnb.470).

## An actual sector crosses by the first ramified step

Let \(q\ge7\), let \(w=v_q(2^{q-1}-1)\), and fix a primitive sector \(C\) of a layer of order \(Dq^a\), where \(a\ge1\) and \(D\) is the fixed power of 2 appropriate to its dyadic color. The sectors here are the whole-color layers with \(q\) not dividing their seed, or the Aurifeuilian halves at color 1. The [sector valuation identities](fermat-mixed-color-exact-valuations.md) give \(v_q(C-1)=a-1+w\). For a factor \(p\mid C\), write
\[
 p=1+Dq^a k_p,\qquad e_p=v_p(C),\qquad b_p=v_q(k_p).
\]
The normalized actual factor sum gives
\[
 w-1
 =v_q\!\left(\sum_{p\mid C} e_p\,q^{-a}\log_q p\right),
 \qquad v_q(q^{-a}\log_q p)=b_p .
\]
In particular some primitive factor satisfies \(v_q(e_p)+b_p\le w-1\). If the smallest value of \(v_q(e_p)+b_p\) is strictly below \(w-1\), that minimum is attained by at least two factors.

For this \(p\), consider the successive steps \(\mathbb Q(\zeta_{q^s},2^{1/q^s})/\mathbb Q(\zeta_{q^s})\) for \(s\le a+b_p=v_q(p-1)\). Its first nontrivial relative Frobenius is at \(s=b_p+1\), by the same cyclic-order calculation. Independently, these steps split at the parent prime \(q\) exactly for \(s\le w-1\). Thus each sector contains an actual factor whose first nontrivial tame step is either inside the parent-split tower or at its first ramified step. No cutoff on the size of that factor is used. This is still a statement about the tame Frobenius at \(p\), not about the multiplicity-two condition at its own wild place.
