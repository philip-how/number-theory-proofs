# Exact fundamental units from odd powers of squarefree bases

*AI-assisted proof note. Unconditional. This describes real quadratic units attached to parity kernels, not squarefree values of a fixed exponential translate.*

Let \(b\ge2\) be squarefree, let \(n\ge1\) be odd, and let \(s\in\{1,-1\}\). Write
\[
 b^n+s=D y^2,\qquad D>1\ \text{squarefree},\quad y>0,
\]
and put \(F=\mathbb Q(\sqrt{bD})\). Define
\[
 x=b^{(n+1)/2},\qquad
 \eta=\frac{(x+y\sqrt{bD})^2}{b}.
\]
The unit \(\eta\) is the fundamental norm-one unit of \(F\) except in the two cases \((b,n,s)=(3,3,1)\) and \((3,5,-1)\), when it is the cube of that unit. There are no norm-negative units in these fields. In particular, for fixed \(b,s\), within the odd exponents and \(D>1\) the field determines the exponent except for \(b=3,s=-1,n=1,5\), which give the same field. The exceptional plus exponent \(n=3\) produces no collision.

## A unit identity with ramified factors

Since \(D\) is coprime to \(b\), \(bD\) is squarefree. Writing \(w=x+y\sqrt{bD}\), we have \(\mathrm Nw=-s b\) and
\[
       \eta=2b^n+s+2 b^{(n-1)/2} y\sqrt{bD}.
\]
Thus \(\eta\) is an integral norm-one unit, with trace \(4b^n+2s\). It is not a square in \(F\), since a square root would put \(\sqrt b=w/\sqrt{\eta}\) into \(F\), contradicting \(D>1\). In a real quadratic field with a norm-negative unit every positive norm-one unit is a square. There is therefore no norm-negative unit here, and if \(U>1\) is the fundamental norm-one unit, then \(\eta=U^k\) for an odd positive integer \(k\).

Write \(T=U+U^{-1}\) and \(j=(k-1)/2\). The positive integer
\[
       B_k=U^{-j}\frac{U^k-s}{U-s}
          =\sum_{i=0}^{k-1}s^i U^{j-i}
\]
is integral because the paired terms are integer traces. The identity of traces gives
\[
                    (T-2s) B_k^2=4 b^n . \tag{1}
\]
In particular \(B_k\) has prime support in \(2b\) and \(v_2(B_k)\le1\) for odd \(b\). If \(b\) is even, the ring of integers of \(F\) has integral square-root coordinates, so all the paired traces in \(B_k\) are even, its central term is odd, and \(B_k\) is odd.

For any odd \(\ell\mid b\), the prime is ramified in \(F\) and conjugation acts trivially on its residue field. The norm of \(U\) is one, so its reduction is \(\pm1\). Since \(k\) is odd and the explicit \(\eta\) reduces to \(s\), one has \(U\equiv s\) there. Normalize \(v_\ell(\ell)=1\); then \(v_\ell(U-s)\ge1/2\). For \(\ell\ge5\) this is strictly above \(1/(\ell-1)\), so the usual lifting-the-exponent argument (or the isometry of the local logarithm on this deeper ball) gives
\[
                     v_\ell(B_k)=v_\ell(k).
\]
At \(\ell=3\) when \(3\nmid k\), the geometric sum defining the quotient is a unit by reduction, giving the same statement without a borderline logarithm. For completeness, the elementary strict-depth formula follows by binomial expansion: if \(v_\ell(z-1)>1/(\ell-1)\), in \(z^\ell-1\) the term \(\ell(z-1)\) has uniquely least valuation; raising to an exponent prime to \(\ell\) preserves the valuation. Apply this to \(z=sU\) and iterate.

## Ordinary growth versus the only borderline prime

Except when \(3\mid b\) and \(3\mid k\), the valuation bounds give \(B_k\le 2k\) (and \(B_k\le k\) if \(b\) is even). For \(b=2\), (1) and oddness give \(B_k=1\), so \(k=1\) directly. For \(b\ge3\), \(T\ge5\): the trace \(3\) would give the field \(\mathbb Q(\sqrt5)\) and trace \(4\) the field \(\mathbb Q(\sqrt3)\), each forcing \(D=1\). For \(k=3\) when \(3\nmid b\), the valuation bounds give \(B_3\le2\), but \(B_3=T+s\ge4\). For odd \(k\ge5\), \(B_5=T^2+sT-1\ge19>10\). Further, \(B_{k+2}/B_k\ge U/2>2\) by the quotient expression (with an even stronger bound if \(s=1\)). Thus \(B_k>2k\) for every such \(k\).

Now suppose \(3\mid b,k\). Since \(B_3=T+s\) divides \(B_k\), and \(T+s\equiv3s\pmod\ell\) for any odd \(\ell\mid b,\ell\ne3\), one has \(B_3=2^c3^d\), \(c\le1\), \(d\ge1\). Also \(T-2s=(U-s)^2/U\) has 3-adic valuation at least one. Applying the trace identity at exponent \(3\) yields
\[
    (U^3+U^{-3}-2s)=(T-2s)B_3^2,\qquad
    v_3(U^3-s)\ge3/2.
\]
Therefore \(U^3\) now satisfies the strict-depth lifting argument at every odd prime dividing \(b\), including \(3\). Apply the earlier bound and growth argument to the bracket at exponent \(k/3\) for \(U^3\): it gives \(k/3=1\). So \(k=3\).

It remains to solve
\[
        (2^c3^d-3s)(2^c3^d)^2=4 b^n .
\]
If \(d>1\), its 3-adic valuation is \(2d+1\), hence \(n=2d+1\) since \(b\) is squarefree. An odd \(\ell\ge5\) dividing \(b\) would force \(\ell^n\mid (2^c3^d-3s)\), larger than this positive factor. If \(d=1\), the factor is at most \(9\), and the 3-adic valuation gives \(n\ge3\), also excluding \(\ell\ge5\). Thus \(b=3\) or \(6\). For \(b=6\), \(c=0\) by oddness of \(B_3\), and the left factor \(3^d-3s\le3^d+3\) cannot be divisible by \(2^{n+2}\) (also when \(d=1\)). For \(b=3,d>1\), the factor must equal \(3\cdot2^{2-2c}\), giving \(c=0,d=2,s=-1,n=5\). For \(b=3,d=1\), testing \(c=0,1\) and both signs gives the one admissible odd exponent \(c=1,s=1,n=3\). In the two surviving cases the units of traces \(5\) in \(\mathbb Q(\sqrt{21})\) and \(10\) in \(\mathbb Q(\sqrt6)\) are the fundamental norm-one units (check the smaller integer traces), and their cubes have the stipulated traces. This proves the classification.

For the field-recovery assertion, the discriminant of a real quadratic field determines the squarefree \(bD\), so for fixed \(b\) the kernel \(D\) is fixed. Distinct nonexceptional \(n\)'s have different traces for the required fundamental unit. In the minus exception the fundamental trace \(10\) occurs at \(n=1\) in the same sign; in the plus exception trace \(5\) is not of the form \(4\cdot3^n+2\).

## Checks and relation to previous work

Exhaustive integer trace inversion for squarefree \(2\le b\le150\), odd \(n\le19\), both signs, and \(D>1\), tested 1,804 rows and isolated exactly the two cubic exceptions. This computation is a check only.

Power-of-two coordinates of ordinary Pell units were studied by [Erazo–Gómez–Luca](https://pure.mpg.de/rest/items/item_3336168_5/component/file_3349497/content). The assertion here is about odd exponents and the simultaneous ramification of all prime factors of a squarefree base. For odd bases the related imaginary class-number divisibility theorem, with the same Mersenne-type minus exception, was established by Nagell and Cohn; see [Cohn's original paper](https://www.impan.pl/shop/en/publication/transaction/download/product/81995). No novelty is claimed for that imaginary class-number result.
