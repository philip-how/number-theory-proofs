# Factorial residue corridors on a density-one set of primes

*AI-assisted partial proof. This excludes genuine prime divisors at nearby factorial indices for almost every prime; it does not exclude prime divisors outside the listed corridors.*

Fix a finite family \(\mathcal P\) of nonzero polynomials in \(\mathbb Z[T]\). Put \(L=\log X\), \(z=\log L\), and set
\[
 E=\lfloor\exp(z^{1/3})\rfloor,\qquad
 U=\exp(z^{2/3}),\qquad
 Y=\lfloor L/(UEz^3)\rfloor,\qquad
 H=\lfloor Y/(3E)\rfloor.
\]
All but \(o(X/\log X)\) primes \(p\in[X,2X]\) have the following simultaneous property. At each center \(\lfloor ap/e\rfloor\) for a reduced fraction \(0<a/e<1\), \(e\le E\), and also at \(0,p-1\), take the radius-\(H\) window clipped to \([0,p-1]\). For every integer subinterval \(I\) in a window with \(|I|\ge H/z\), for **every** nonzero constant residue \(c\bmod p\), and for each \(P\in\mathcal P\), both counts
\[
 \#\{n\in I:p\mid n!+c\ \text{or}\ p\mid n!-c\},
 \qquad
 \#\{n\in I:p\mid n!+P(n)\ \text{or}\ p\mid n!-P(n)\}
\]
are at most \(O_{\mathcal P}(z\exp(-2z^{1/3}))|I|\). In particular the excluded fraction tends to one uniformly, with window radius \(H=(\log X)^{1-o(1)}\). The same conclusion holds for prime-square divisibility simply by containment.

The density-one assertion differs from the [exact-radix construction](factorial-exact-radix-residue-corridors.md), which has a sharper pointwise discrepancy on specially selected primes and also treats a much larger individual moving denominator. Here no particular character phase is prescribed.

## 1. Finite menus of local ratio vectors

For any center write \(r=ap-e\lfloor ap/e\rfloor\), so the step at offset \(i\) is \((ei-r)/e\bmod p\). For interior centers \(1\le r<e\) and \((r,e)=1\). Split each window at its center into two halves, so the step numerators between any two rows in a single half have the same sign. Their absolute values, in forward or reverse order, are terms of a positive arithmetic progression of common difference \(e\), each coprime to \(e\). At lower endpoint use ordinary steps \(i\), and at the upper endpoint use \(\chi((p-1-i)!)=\chi(i!)^{-1}\) for any odd-order character, by Wilson. An endpoint polynomial target is correspondingly \(P(i)\) or \(P(-1-i)\).

Take a rational prime set \(\mathcal S\) containing the primes up to \(Y\) and the prime factors of all nonzero cleared polynomial numerators
\[
                e^{\deg P}P(i-r/e)
\]
for \(e\le E\), reduced residues \(r\) as above, \(|i|\le H\) and fixed \(P\) in the list. Include the endpoint polynomial values just described. All step factors belong to \(\mathcal S\), since \(|ei-r|\le E(H+1)\le Y\). The total logarithmic norm of this menu satisfies
\[
              \sum_{q\in\mathcal S}\log q
              =O_{\mathcal P}(Y+E^2H\log(2Y)).
 \tag{1}
\]
Each numerator has size \(O_{\mathcal P}(Y^{\deg P})\), hence is a unit modulo \(p\) unless it is zero as an integer. That case cannot give a hit and can be discarded. There are only \(O_{\mathcal P}(E^2)\) tests, one per sign-side, reduced \((e,r)\) and target polynomial, including the test without a polynomial for all constant targets.

Fix an odd prime \(\ell\) with \(\exp(8z^{1/3})\le\ell\le U\). Encode a rational ratio by its prime-valuation vector in \(\mathbb F_\ell^{\mathcal S}\); a sign is irrelevant to an odd-order character. In each test form the row vectors by cumulatively adding the step vectors from a reference row, and subtracting the polynomial-target vector when one is present. At the reflected endpoint use the negative cumulative step vector. The reference row brings an unknown additive color constant which does not affect a largest color class.

Any pair of vectors at a gap \(h\ge z^2\) is distinct. Indeed the progression of the absolute step numerators has at least \(\pi(h)\) distinct prime divisors by [Shorey–Tijdeman's distinct-factor bound](https://pub.math.leidenuniv.nl/~tijdemanr/shoretij.pdf), §2.2, for primitive arithmetic progressions; when \(e=1\), every prime at most \(h\) occurs in the interval of \(h\) consecutive integers. Thus there are \(\gg h/\log h\) candidate prime divisors \(q>h/2\). None divides \(e\); each divides at most two numerator terms because the offsets run through only \(h\) positions modulo \(q\). The valuation is positive and at most \(2\log Y/\log 2<\ell\). At most \(O_{\mathcal P}(\log Y)=O_{\mathcal P}(z)\) primes divide the two polynomial numerators at the boundary rows, so one may choose a \(q\) unaffected by subtraction of the target vectors. Reversing the progression only reverses a sign in the vector difference. For the constant case there are no target numerators to discard.

## 2. Most character vectors give uniformly small color classes

For a uniform random \(w\in\mathbb F_\ell^{\mathcal S}\), the color of a vector \(v\) is \(w\cdot v\). Distinct vectors have the same color with probability exactly \(1/\ell\). If \(N_a\) counts the number of rows of color \(a\), then in any one test
\[
  \mathbb E_w\sum_{a\in\mathbb F_\ell}N_a^2
        \ll H^2/\ell+Hz^2.
\]
The second term covers all short-gap pairs and the diagonal. Since \(H\gg Uz^2\), Markov's inequality bounds the failure of \(\sum_aN_a^2\le H^2/\sqrt\ell\) by \(O(\ell^{-1/2})\). Across the whole finite menu the bad fraction is \(O_{\mathcal P}(E^2/\sqrt\ell)\). Its defining condition is unchanged by multiplying \(w\) by a nonzero scalar. On good vectors every color class has size at most \(H/\ell^{1/4}\). In any smaller subinterval the count is still bounded by this whole-side cap.

This calculation is over Kummer coordinates, not an assumption that physical factorial values are independent or uniformly distributed.

## 3. Transfer the character counts to primes

For a fixed \(\ell\) use \(K_\ell=\mathbb Q(\zeta_\ell)\) and \(M_\ell=K_\ell(q^{1/\ell}:q\in\mathcal S)\). The rational primes in \(\mathcal S\) are independent in the Kummer group by their valuations (the indices in \(K_\ell\) are prime to \(\ell\)). The relative Galois group is \(\mathbb F_\ell^{\mathcal S}\); rational conjugation acts by scalar multiplication. Therefore the bad vector set is a union of full rational conjugacy classes among elements fixing \(K_\ell\). At a prime that splits in \(K_\ell\), the Frobenius coordinates give such an odd-order residue character, with the predicted colors of all prescribed rationals.

The conductor proof is as in the [exact-radix note](factorial-exact-radix-residue-corridors.md). The log of the maximum relative conductor is \(O(\ell\sum_{q\in\mathcal S}\log q+\ell\log\ell)\) by tame support and the principal unit calculation at \(\ell\). In the present parameters, (1) gives \(O_{\mathcal P}(L/z^2)\) for the full log parameter in [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf). The base degree is at most \(U=L^{o(1)}\). Both displayed errors in that theorem tend uniformly to zero. The only possible real exceptional relative character is trivial (the Kummer group has odd order); the only nontrivial real Dirichlet factor of \(\zeta_{K_\ell}\) has conductor \(\ell\le L^{o(1)}\). Siegel's theorem with a fixed exponent ensures the real-zero term is uniformly negligible. Subtract the endpoint Chebotarev formulas. Since each is relative to the class fraction, summing over arbitrarily many classes in this finite extension does not multiply the relative error. The number of bad split primes at order \(\ell\) is thus
\[
 \ll_{\mathcal P}\frac X{\log X}\frac{E^2}{(\ell-1)\sqrt\ell}.
\]
All radicands are \(O_{\mathcal P}(Y^d)\) for fixed \(d\) (enlarge \(d\) to at least one), so no ramified prime in \([X,2X]\) has been overlooked. Summing over \(\ell\) bounds the number of primes with **any** bad split order by \(O_{\mathcal P}((X/\log X)\exp(-2z^{1/3}))\).

Finally almost every prime in the dyad has at least one split order \(\ell\) in the stated range. For a uniform prime \(p\) in the dyad count such orders with \(p\equiv1\bmod\ell\). Its mean is \(\mu+o(1)\), where
\[
 \mu=\sum_{\exp(8z^{1/3})\le\ell\le U\atop\ell\ \mathrm{prime}}
                       \frac1{\ell-1}\sim\tfrac13\log z\to\infty.
\]
The second moment, using the class 1 modulo \(\ell\ell'\) for distinct orders, gives variance \(O(\mu)\). The prime number theorem in progressions in the Siegel–Walfisz range applies uniformly: all those moduli, and the number of pairs of orders, are \(L^{o(1)}\), so its power-of-\(L\) errors sum to \(o(1)\) after normalization. Chebyshev makes the primes with no split order a fraction \(O(1/\mu)\). Off these exceptions and the bad split primes, take any available good order. A hit to \(\pm c\) forces the same character color, while a hit to \(\pm P(n)\) forces the corresponding quotient color. Use both half-window bounds and \(|I|\ge H/z\) to obtain the theorem.

The proof controls almost all primes, but only rows in the stated narrow windows for each prime. It leaves unrestricted singleton square witnesses to a fixed shifted factorial open.
