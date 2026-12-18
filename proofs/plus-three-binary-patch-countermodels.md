# Localized binary changes can reverse a whole +3 square-contact block

*AI-assisted comparison note. The modified starts are actual integers but not powers of two. This is a limit on an argument using approximate binary starts or specified finite local data, not a construction of square divisors at the true starts.*

Let \(0\le h\le H\), and assign distinct ordinary primes \(p_h>H+1\) to any selected set of rows \(J\). Write \(R\) for an odd modulus coprime to the assigned primes. There are two integer starts
\[
 T_{\rm yes}=2^N+2^m t_{\rm yes},\qquad
 T_{\rm no}=2^N+2^m t_{\rm no},
\]
agreeing with \(2^N\bmod R\), with bits below \(m\) and above a common patch unchanged, as long as that patch fits below bit \(N\). Across the whole block, the two sequences \(2^hT+3\) have identical first-power hit patterns at all assigned primes. At \(p_h\), the yes sequence has exact valuation 2 at row \(h\) and no square hit at other rows, while the no sequence has no square hit at any row at that prime. A patch of length
\[
 \log_2 R+2\sum_{h\in J}\log_2 p_h+\log_2(|J|+1)+O(1)
 \tag{1}
\]
suffices. If the assigned primes are first-power owners at the genuine start in their assigned rows, the common first-power data preserve those genuine patterns. Existence of such genuine assignments in a desired prime band is not asserted.

For the yes start, impose \(2^hT\equiv-3\bmod p_h^2\) and \(T\equiv2^N\bmod R\) by CRT on \(t\), with modulus \(Q=R\prod p_h^2\). Start with the least nonnegative solution and add \(uQ\) for \(u=0,\ldots,|J|\). At each assigned prime, avoiding depth three removes just one residue of \(u\bmod p_h\), hence at most one of these trials. Some trial works. The lifted period at an ordinary prime is \(p_h\operatorname{ord}_{p_h}(2)>H\), so the square hit at that prime is unique in the block. For the no start, keep the same residue of \(T\bmod p_h\), but choose a lift modulo \(p_h^2\) avoiding the at most \(H+1\) square-producing residues across the entire block. CRT then gives the no start in the same patch budget. First-power conditions at all rows agree because the two starts agree modulo each assigned prime.

The dependence on the patch length has the right order in a polynomial prime-size regime. Suppose there are \(S\gg P/\log P\) ordinary primes in a pool in \([P,2P]\) and \(S\ge2|J|\). There are at least \((S/2)^{|J|}\) injective assignments. Any one integer start of \(N+1\) bits has at most \(O((N+H)/\log P)\) distinct square divisors from this pool at each row, by multiplying the prime squares. Thus to realize every assignment by changing a fixed \(K\)-bit patch requires
\[
             K\ge |J|\log_2\!\left(\frac{cP}{N+H}\right)
\]
for some constant \(c>0\). For \(P=N^{1+\eta}\), fixed \(\eta>0\) and \(H\le N\), this matches (1) up to constants when \(R\) is omitted and the patch fits. A pool of the required order in a fixed-ratio interval is provided, for example, by the [weighted ordinary-prime estimate](non-wieferich-density-asymmetric.md), with a change of the fixed ratio if necessary; the counting assertion itself assumes the stated pool.

There are also overwhelmingly many clean starts in a suitable such patch family. For \(0\le t<2^K\), fixed \(h\) and odd \(p\) select at most one residue of \(t\bmod p^2\). The proportion of starts with any square hit in rows \(0,\ldots,H\) from primes \(P\le p\le U\) is therefore
\[
 O\left(\frac{H+1}{P\log P}+\frac{(H+1)U}{2^K\log U}\right).
\]
This uses the usual prime upper count and \(1/p^2\) tail. It is an average over the patch, not an estimate for the distinguished start \(t=0\).

Finally every polynomial identity of fixed coefficients in a finite collection of the shifted rows that holds for all genuine starts \(T=2^N\) also holds for every \(T\): after substitution it is a polynomial in one variable with infinitely many roots. The corresponding statement holds for rational identities away from their poles. This explains why preservation of those identities together with long leading and trailing binary segments cannot settle the singleton problem by itself. The earlier [profinite local comparison](plus-three-square-root-local-perturbation.md) preserves genuine tame data globally in a different sense; the distinction here is the localized finite patch in a single integer start.

## A related fact for true dyadic starts, with a period cost

If the assigned ordinary primes lie in one band \(P\le p<2P\) and already have their assigned tame contacts at a true start \(2^N\), genuine powers of 2 can also realize either specified square pattern after changing the starting exponent. This statement has a different size cost and does not preserve a short binary patch. Let \(D\) be the least common multiple of the \(d_p=\operatorname{ord}_p(2)\), optionally enlarged by any fixed collection of small-prime periods coprime to the assigned primes. No assigned \(p\) divides any \(d_q\) in this band: it would divide \(q-1<2P\), forcing \(q-1=p\), impossible for odd primes. Hence \(p\nmid D\).

Vary the start as \(2^{N+Dv}\), \(v\ge0\). The base \(2^D\) is tame-trivial but ordinary at each assigned prime. All original first-power hits are preserved there, and at a tame hit each square condition prescribes exactly one class of \(v\bmod p\); requiring depth three fixes one lift modulo \(p^2\). CRT gives \(v<(|J|+1)\prod_{h\in J}p_h\) for the dirty pattern by the same at-most-one-forbidden-trial argument. For the clean pattern each prime forbids at most \(H+1<p\) classes of \(v\), so CRT again applies. Any extra small-prime data included in \(D\) are preserved. The increase in the starting exponent can be of order \(D(|J|+1)\prod p_h\), generally much larger than the primes themselves. This is not a method for imposing or excluding high singleton owners at a predetermined exponent.
