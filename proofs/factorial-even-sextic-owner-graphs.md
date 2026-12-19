# Pointwise exclusion of even sextic graphs at shifted factorials

*AI-assisted proof note, unconditional.* Fix a nonzero signed squarefree integer \(c\). There is an absolute \(\eta>0\) such that, for all sufficiently large \(n\), there is no integer \(x\) and no integers \(a,b\) with \(|a|,|b|\le n^\eta\) satisfying
\[
 n!+c=x^2(x^4+a x^2+b)
\]
unless \(b=c-1-a\). For \(c=\pm1\) and any fixed \(A\), for sufficiently large \(n\) there are no solutions anywhere in the box \(|a|,|b|\le(\log n)^A\). In particular \(x\) can be an actual prime-square owner, but only the displayed graph of cofactor values is excluded.

## 1. A derangement for each rootless polynomial

Let \(P(Y)=Y^3+aY^2+bY-c\) and \(f(T)=P(T^2)\). The rational root test on \(P\) shows that the only root of \(P\) which can be a rational square is 1: it must be a nonzero integral square dividing the signed squarefree \(c\). Thus \(f\) has a rational root exactly on \(b=c-1-a\).

Suppose \(f\) is rootless over \(\mathbb Q\). Its splitting field has an automorphism deranging the distinct roots. If \(P\) is irreducible, its transitive action on the three squared-root labels has a derangement by Burnside's orbit-counting lemma, and any lift deranges the roots of \(f\).

If \(P\) has one rational root \(r\) and a remaining irreducible quadratic \(Q\), then \(r\) is a nonsquare. If \(Q(T^2)\) is irreducible quartic, any prescribed nontrivial index-two coset in its splitting group contains a derangement. In the regular groups \(C_4,V_4\) this is immediate; \(A_4\) has no such quotient; \(S_4\) has an odd 4-cycle. In the square action of \(D_4\), after dividing by its center, the only coset with no derangement is the diagonal-reflection coset. The complement of any index-two subgroup contains two quotient cosets, since the center is the commutator subgroup. This proves the claim. Thus if \(\sqrt r\) is in the quartic splitting field, take a derangement in the nontrivial quadratic coset there; otherwise adjoin it and independently choose its nonsplit action. If instead \(Q(T^2)\) splits into quadratics, the involution \(T\mapsto-T\) swaps them (if it preserved both they would be even and split \(Q\)). They therefore have the same quadratic discriminant field. Taking simultaneously the nontrivial action in that field and in \(\mathbb Q(\sqrt r)\) deranges all roots; the two fields are either equal or independent.

If \(P\) splits, all its roots are nonzero nonsquare integers. Three nontrivial quadratic characters have simultaneous value \(-1\) unless their product is trivial: in an elementary abelian 2-group the only possible incompatible relation has odd length, and singleton relations are excluded. Their product has square class \(c\), trivial only if \(c=1\). But integer roots with product 1 are \(\pm1\), with at least one \(+1\), contradicting rootlessness. This argument handles repeated roots by using the action on distinct roots.

## 2. The pointwise exclusion

Let \(g\) be the monic integral squarefree part of \(f\). Its height and the discriminant of its splitting field are bounded by fixed powers of \(1+|a|+|b|+|c|\) (degree bounded, integral roots of polynomial height, bounded-size primitive-element combination of conjugates). The sets of roots of \(g\) and \(f\) agree modulo any prime, since \(g\mid f\mid g^6\) as monic integral polynomials. Enlarge the splitting field by adjoining the square root of the positive squarefree product of primes dividing \(2\operatorname{disc}(g)\). This forces all such primes to ramify, and the discriminant of the enlarged normal field is still polynomially bounded in the coefficient height.

The [unconditional least-prime Chebotarev bound of power-discriminant type](https://arxiv.org/abs/1508.00287) supplies a rational prime in the lifted derangement class below an absolute fixed power of the enlarged discriminant, up to an absolute factor. It is unramified, so its Frobenius genuinely detects the roots of \(g\). Consequently, for some absolute \(\eta>0\), \(|a|,|b|\le n^\eta\) makes this prime \(q\le n\) for all large \(n\) with \(c\) fixed. But \(f(x)=n!\) then supplies a root modulo \(q\), a contradiction.

## 3. The rational-root line at polylogarithmic height

On the line \(b=c-1-a\),
\[
 f(T)=(T^2-1)\bigl(T^4+(a+1)T^2+c\bigr).
\]
Put \(\Delta=(a+1)^2-4c\). If \(\Delta\) is nonsquare, then at good primes inert in \(\mathbb Q(\sqrt{\Delta})\) the quartic factor has no root, so the entire factorial valuation must lie in \(x^2-1\). For polylogarithmic \(a\) the quadratic conductor is polylogarithmic in \(n\). Uniform Siegel–Walfisz, after discarding \(q\le\exp(\sqrt{\log n})\), gives inert-prime harmonic mass \((1/2+o(1))\log n\); the discarded terms are \(o(\log n)\), and \(v_q(n!)\ge n/q-1\) gives the same leading fraction of \(\log n!\). This is impossible because \(\log|x^2-1|=(1/3+o(1))\log n!\).

If \(\Delta\) is square, the two integer roots of \(Y^2+(a+1)Y+c\) have product \(c\). For \(c=1\) they are both \(+1\) or both \(-1\): the pure cube \((T^2-1)^3\) contradicts valuation 1 at primes in \((n/2,n]\), and \((T^2-1)(T^2+1)^2\) contradicts the same inert-mass argument at primes \(3\bmod4\). For \(c=-1\) the roots are \(1,-1\); \((T^2-1)^2(T^2+1)\) cannot give valuation 1 at a prime \(q\equiv3\bmod4\) in \((n/2,n]\). The prime number theorem in fixed progressions supplies such a prime for large \(n\). This finishes the full polylogarithmic box for the unit shifts.
