# Rough affine seed blocks: actual native, reciprocal, or private nonreciprocal low-residue sources

31 December 2026. AI-assisted follow-up to the elementary cyclotomic low-residue mixed incidence theorem. The key new choice is an affine seed \(n=1+Hj\) rather than a multiple of \(H\), with the step absorbing every small prime except the auxiliary. The elementary norm identity still forces mixed exact-residue-depth-one sources on almost every actual seed. Moreover a noncontact source that does not pass to the reciprocal shifted-power family must contain a large tame prime factor of the seed and is **private** in the entire block. This is an explicit true-prime classification, not a model of arbitrary source positions. It does not settle the unrestricted prime bank or fixed-shift squarefree infinitude.

## 1. Setup and actual low-residue mixed incidence

Let \(a\ge2\), \(c\ne0\) be signed relatively prime integers (\(\gcd(a,|c|)=1\)), and let \(\ell\ge5\) be ordinary to \(a\), \(\ell\nmid ac\), with \(\beta_a=(a^{\ell-1}-1)/\ell\not\equiv0\bmod\ell\) and \(\beta_c=(c^{\ell-1}-1)/\ell\bmod\ell\). All statements before the native interpretation are unconditional.

Take integer length \(L\ge3\) and step \(H\) even, prime to \(\ell\), divisible by every prime \(r\le L\) other than \(\ell\). Such a step exists, for example the product of these primes, or the lcm of integers \(\le L\) prime to \(\ell\); no divisibility by \(\operatorname{ord}_\ell(a)\) is required. If \(L<2\) one would separately insert 2, but here \(L\ge3\), \(\ell\ge5\). Sample the actual integers
\[
                    n=1+Hj,\qquad 0\le j<L .                   \tag{1}
\]
All seeds are odd and coprime to every prime \(\le L\) except possibly \(\ell\).

Put \(x=a^n\) and \(F(n)=\Phi_{2\ell}(x,c)>0\). Every prime \(q\ne\ell\) dividing it is prime to \(ac\), with exact residue order \(\ell\) of \(z=-a^n/c\). The elementary normalized norm expansion from the previous note gives the exact identity
\[
 \sum_{q\mid F(n),\,q\ne\ell}v_q(F(n))\frac{q-1}{\ell}
   \equiv
 \begin{cases}
 (n\beta_a x+\beta_c c)/(x+c),&x+c\not\equiv0\bmod\ell,\\
 (n\beta_a+\beta_c)/2,&x+c\equiv0\bmod\ell .
 \end{cases}                                                    \tag{2}
\]
This is just the binomial expansion of the true positive norm normalized by its possible singular factor \(\ell\), and all non-\(\ell\) prime divisors are \(1\bmod\ell\). Only primes of exact \(v_\ell(q-1)=1\) can contribute; we call them low-residue sources.

For such an actual prime write \(d=\operatorname{ord}_q(a)=\ell^b e\), \(b=0\) or 1, \(\ell\nmid e\). If \(b=1\), the exact ratio \(z\) lies in the base subgroup and \(-c\) belongs there; the prime truly contacts the original family \(a^n+c\) in one phase \(r_q\bmod d\). Its norm support is \(n\equiv r_q\bmod e\), except \(n\equiv r_q\bmod d\) is excluded. If \(b=0\), the order-\(\ell\) ratio lies outside the base subgroup, hence \(-c\) does not belong to that subgroup and this prime is a noncontact (c-only in the earlier dual-symbol terminology). Its norm contacts lie in one phase modulo \(d=e\), because a quotient of two such ratios belongs both to the order-\(\ell\) subgroup and to \(\langle a\bmod q\rangle\), whose order is prime to \(\ell\). These true phase descriptions are independent of valuations in (2).

Call the prime absorbed if \(e\mid H\), otherwise mixed. **Every actually occurring absorbed low-residue prime** of either type divides the same fixed integer
\[
                                a^\ell+c^\ell .                 \tag{3}
\]
Indeed \(e\mid H\) and (1) give \(n\equiv1\bmod e\). In both types \(d\mid\ell(n-1)\). Hence \(a^{\ell n}=a^\ell\bmod q\), while the exact order of \(z\) gives \(c^\ell=-a^{\ell n}\bmod q\). This proves (3). Its integer value is nonzero by coprimality (\(c=-a\) is excluded), also when \(c=-1\) or \(1\). Thus the number \(B\) of absorbed sources is at most
\[
                 B_0=\frac{\log|a^\ell+c^\ell|}{\log(\ell+1)}
                                      \ll_{a,c}\ell/\log\ell.     \tag{4}
\]
This is independent of the step's potentially enormous height, and of \(L\).

The same actual valuation baseline argument as in the elementary mixed theorem applies on this affine prefix. On active positions, \(v_q(F(n))=v_q(z_n^\ell-1)\). For absorbed \(q\), since \(d\mid\ell H\), comparing two active indices \(j,j'\) different modulo \(q\) gives
\[
 v_q(z_n^\ell-z_{n'}^\ell)=v_q(a^d-1)+v_q(H)
\]
by LTE. If fewer than two distinct \(q\)-classes occur among its active indices, this would contradict the presence of at least two active positions of different \(j\bmod q\) in the first three indices whenever compatible: there is at most one pole class modulo \(\ell\), \(\ell\ge5\), \(q>\ell\). Thus, as before, either every active valuation is the same smaller value than the displayed baseline, or all are at least the baseline and the strictly larger ones lie in a single residue class modulo \(q\). For \(b=1\) there is additionally one hole class modulo \(\ell\) at which the norm factor is absent; for \(b=0\) there is no hole on a compatible absorbed step. Hence the combined contribution of all absorbed low-residue sources to (2) is a constant outside at most
\[
                       2B_0\lceil L/\ell\rceil
\]
positions (each hole and depth exception costs at most \(\lceil L/\ell\rceil\), since \(q>\ell\)). This reasoning retains actual variable-depth exceptions and assumes no ordinary/Wieferich class for selected primes.

Partition \(0\le j<L\) into consecutive integer blocks of at most \(\ell\) positions. On a block \(j=j_0+k\), equality of the regular target on the right of (2) to any fixed constant \(C_0\) is
\[
                  (\beta_a H k+D)G^k=M,\qquad G=a^H\bmod\ell ,
\]
with \(\beta_a H\ne0\). If \(M=0\), at most one match occurs. Otherwise comparing two matches at nonzero integer difference \(h\), \(|h|<\ell\), specifies at most one possible starting residue \(k\) by
\((G^h-1)(\beta_a H k+D)=-\beta_a H h G^h\), and none if \(G^h=1\). Counting ordered pairs gives at most \(1+\sqrt{2\ell}\) regular matches, regardless of block completeness. Singular equality is affine in \(k\) with nonzero slope and adds at most one. Thus the right target matches the absorbed constant on at most \((2+\sqrt{2\ell})\lceil L/\ell\rceil\) seeds.

As all higher residue-depth primes vanish identically in (2), at any seed outside these losses some **actual mixed exact-residue-depth-one source** must occur (and have nonzero contribution). In total the real number of such seeds is at least
\[
                  L-(2B_0+2+\sqrt{2\ell})\lceil L/\ell\rceil .    \tag{5}
\]
In particular this is \((1-O_{a,c}(1/\log\ell))L\) uniformly for every \(L\ge\ell\), or for \(L\) comparable to \(\ell\), as \(\ell\to\infty\). If only a few positions are retained, the elementary bound (5) remains valid without an asymptotic claim. The construction can use \(\ell\in[L,4L]\) ordinary and \(H=\operatorname{lcm}(1,\ldots,L)\) when \(\ell>L\). The more flexible fixed-auxiliary long-prefix case \(L\ge\ell\) uses the stipulated exclusion of \(\ell\) from \(H\), so no circular step entry is needed.

## 2. Exact reciprocal criterion for c-only sources

Take a true c-only low-residue source \(q\) on seed \(n\) in (1). Put \(g=-a\bmod q\) and \(D=\operatorname{ord}_q(g)\). Because \(\operatorname{ord}_q(a)\) is prime to \(\ell\) and changing a sign only affects the 2-primary part of order, \(\ell\nmid D\). Since \(n\) is odd and \(z=-a^n/c\) has order \(\ell\), we have \(c=g^n z^{-1}\). In the cyclic residue group the two components have relatively prime orders, so exactly
\[
                    \operatorname{ord}_q(c)
                   =\ell\,D/\gcd(n,D).                          \tag{6}
\]
A *reciprocal contact* means \(q\mid c^u+a\) for some positive integer \(u\); equivalently \(g=-a\) belongs to the subgroup generated by \(c\bmod q\). By cyclicity and (6), this holds **if and only if**
\[
                               \gcd(n,D)=1.                     \tag{7}
\]
In that case the exact reciprocal phase is given by the CRT congruences
\[
                         \ell\mid u,\qquad nu\equiv1\bmod D .
\]
These congruences are necessary and sufficient (the two components of \(c^u\) must be respectively \(g\) and 1 in the coprime subgroups), and there are infinitely many positive representatives. Thus reciprocal eligibility is an exact actual contact, not a subgroup-size heuristic. If the prime is ordinary to \(c\), ordinary lifting further gives recurrent square and every exact positive depth in that reciprocal family; no ordinary-to-\(c\) assumption is made here.

If it is nonreciprocal, choose any prime \(t\mid\gcd(n,D)\). Because \(n=1+Hj\), \(t\nmid H\); and since \(\ell\nmid D\), \(t\ne\ell\). All primes at most \(L\) other than \(\ell\) divide \(H\), hence \(t>L\). Moreover \(t\) is odd, as \(n\) is odd, so it divides \(d=\operatorname{ord}_q(a)\), whose odd part equals that of \(D\). In particular
\[
                     q\equiv1\bmod \ell t,\quad t>L,
                     \qquad q>\ell L.                           \tag{8}
\]
This is a real large prime factor of the seed and of the tame order.

Such a nonreciprocal c-only source is **private to one index** throughout the complete affine block (1). If it divided a second norm at \(n'=1+Hj'\), its c-only phase modulo \(d\) gives \(d\mid H(j-j')\), hence \(t\mid j-j'\) since \(t\nmid H\); but \(0<|j-j'|<L<t\). This is impossible. No assumption about its valuation or Wieferich status to either base is needed.

C-only primes also cannot be reused across different auxiliary primes, even on different blocks. Their coset of \(-c\) modulo \(\langle a\bmod q\rangle\) has exact order \(\ell\): its inverse coset is that of \(z\) of prime order \(\ell\), and \(z\notin\langle a\rangle\) because the base order is prime to \(\ell\). This quotient order determines \(\ell\) intrinsically. Such a prime cannot be a selected primal source at any other auxiliary either, because it lacks an original contact.

## 3. Actual trichotomy and scope

By (5), at least its displayed number of actual seeds have a mixed low-residue prime of one of the following kinds:

1. **Primal contact source:** \(v_\ell(\operatorname{ord}_q(a))=1\), \(-c\in\langle a\bmod q\rangle\). Under hypothetical eventual squarefreeness of \(a^n+c\) this is a genuine base-\(a\) Wieferich prime, since an ordinary tame primal contact lifts to recurring squares. Under finite ordinary primal support this conclusion also holds for large enough auxiliary \(\ell\) (the finite ordinary primes are smaller than \(\ell\)). Without either premise it is simply an actual prime contact.
2. **Reciprocal c-only source:** \(v_\ell(\operatorname{ord}_q(a))=0\), \(-c\notin\langle a\rangle\), and \(-a\in\langle c\rangle\), with the exact reciprocal CRT phase above.
3. **Private nonreciprocal c-only source:** \(v_\ell(\operatorname{ord}_q(a))=0\), neither primal nor reciprocal contact, and a genuine prime \(t>L\) dividing both the seed and its tame order. This source divides only one sampled norm in the block, and also lies in a unique auxiliary color among all c-only sources.

All selected primes have the true norm height bound \(\log q\le\ell(n\log a+\log(|c|+1))\); e.g. using the lcm of all prime-to-\(\ell\) integers \(\le L\) as the step gives \(H=\exp(O(L))\), and hence the explicit though large upper height \(O_{a,c}(\ell L\exp(O(L)))\).

This shifts the unrestricted c-only escape to either true reciprocal arithmetic or private high-order nonreciprocal contacts, not arbitrary opaque periods. It neither bounds the reciprocal bank nor excludes the private high-order bank, so no all-good contradiction or fixed-shift squarefree infinitude is established.
