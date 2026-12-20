# Private valuation-one primes in auxiliary families of actual factorial square owners

*AI-assisted proof note. The main result uses the direct cyclic simple-prime estimate, not the full abc theorem. The exterior-offset extension below permits arbitrarily large polynomial-size banks even at owners just above `n`. It describes consequences of an actual square owner; it does not exclude that owner.*

Fix \(c\ne0\), put \(F=n!\), \(L=\log F\), \(s=\operatorname{sgn}(c)\), and suppose \(p>n\) is prime with \(p^2\mid F+c\). As in the [universal cofactor construction](factorial-universal-cofactor-families.md), put \(Q=(F+c)/(|c|p^2)\), and for integers \(a\le p/2\) with \(|c|a\mid F\) set
\[
 d_a=p-a,\quad k_a=2p-a,\quad
 M_a=\frac{d_a^2 Q-s}{a},\qquad Y_a=\frac{d_a^2 F}{|c|a}.
\]
Then \(M_a\) is a positive integer for large \(n\), and \(p^2 M_a=Y_a-s k_a\). Write \(\alpha=0.1380135165\ldots\) for the constant in the direct cyclic estimate.

Every admissible auxiliary value has simple-prime log weight at least
\[
           \sum_{\ell\parallel M_a}\log\ell
                          \ge\alpha L-O_c(n+\log p).
 \tag{1}
\]
In particular the following range has a large private exact-once family. Fix \(\varepsilon>0\) and allow
\[
 \log p\le
    \frac{(\log n)^2}{\log\log n}
          \left(1+\frac{1-\varepsilon}{\log\log n}\right).
 \tag{2}
\]
Take all \(y\)-smooth \(a\le T=\lfloor p/2\rfloor\), with \(y=n/(\log n)^3\). If \(S=\Psi(T,y)\) is their number, then all but \(o(S)\) labels have at least \((\alpha-o(1))L\) of valuation-one log weight in primes private to that label in this family, above \(S L/\log\log n\). Consequently, for every fixed \(B>1\) an actual owner \(n<p\le n^B\) forces \(\gg_B p\) auxiliary cofactors with distinct private valuation-one primes. The larger range (2) has \(S=(1+o(1))T\rho(\log T/\log y)\), where \(\rho\) is the Dickman function.

## Transferring the cyclic bound

The integrality is immediate from \(p^2Q=F/|c|+s\) and \(d_a\equiv p\bmod a\). For (1) use the same two-point cyclic argument as in [the shifted-factorial simple-prime estimate](factorial-simple-primes-cyclic-spectral.md), now on
\[
                    u=-s Y_a/k_a,\qquad v=u+1=-s p^2 M_a/k_a .
\]
Here \(|u|\gg_c F\), and \(\log|u|=L+O_c(\log p)\), since \(p/2\le d_a<p\) and \(a\le p/2\). In particular \(u,v\) have the same archimedean sign. At each positive-valuation prime of \(u\), the proof loses \(O(\log\ell)\) from its leading gain per unit of valuation, apart from the separately discarded primes 2 and 3. The radical of the reduced numerator divides \(\operatorname{rad}(F d_a)\), so the former losses sum to \(O(n+\log p)\); the latter prime valuations also cost \(O_c(n+\log p)\). All denominator losses sum to \(O(\log k_a)\). The archimedean estimate is the same in terms of \(\log|u|\). Thus the cyclic global inequality gives
\[
       \sum_{v_\ell(v)=1}\log\ell\ge \alpha L-O_c(n+\log p).
\]
Discard primes dividing \(k_a\), at log cost \(O(\log p)\). The remaining valuation-one primes have valuation exactly one in \(p^2 M_a\), hence are different from \(p\) and have valuation exactly one in \(M_a\). This gives (1) without a parity sieve.

## The smooth offsets and privacy budget

Each \(y\)-smooth \(a\le T\) is admissible in (2). At a prime \(\ell\le y\), \(v_\ell(F)\ge\lfloor n/y\rfloor\), whereas \(v_\ell(|c|a)=O_c(\log p)\); primes dividing the fixed \(c\) are eventually in that range. [Hildebrand's uniform Dickman estimate](https://doi.org/10.1016/0022-314X(86)90013-2) gives the stated \(S\) asymptotic here. For \(\log p\) at the upper end of (2), the [Dickman asymptotic of de Bruijn](https://tenenb.perso.math.cnrs.fr/PPP/Diff-diff_eqns.pdf) implies
\[
       \log\rho(\log T/\log y)
             \ \ge\ -\log n+\frac{\varepsilon}{2}
                                  \frac{\log n}{\log\log n}
\]
for sufficiently large \(n\): with \(D=\log\log n\), the expression \(\log u+\log\log u-1\) for \(u=\log T/\log y\) equals \(D-1+O(\log D/D)\) near that endpoint. The error \(O(\log\log u/\log u)\) in the Dickman logarithm is smaller than the stated margin. For smaller \(p\) use monotonicity. Consequently
\[
                    \frac{S L}{T(\log p+\log n)}\longrightarrow\infty
 \tag{3}
\]
uniformly, and \(Y=SL/\log\log n\) satisfies \(Y/T\to\infty\) and \(\log Y=O(\log p+\log n)\).

For any prime \(\ell\le n\) dividing \(M_a\), the identity for \(p^2M_a\) implies \(\ell\mid |c|a k_a\): otherwise \(Y_a\equiv0\) and \(k_a\not\equiv0\). The total simple-prime weight from these primes is at most \(O_c(S\log p)\). For every \(\ell>n\) the congruence \(d_a^2 Q\equiv s\bmod\ell\) is necessary for a hit, and hence at most two \(a\)-residues can hit. Their count in the entire interval is at most \(2(T/\ell+1)\). Summed through \(Y\), the simple-prime log weight is at most \(O(T\log Y+Y)\).

If a prime above \(T\) is shared by two distinct labels, it divides \(d_a+d_b=2p-a-b\), since it cannot divide \(d_a-d_b\). There are \(O(T)\) possible sums, each giving at most \(O(\log p)\) log weight, and any such prime hits at most two labels. Thus the total shared high-prime log weight is \(O(T\log p)\), even when \(Y<2p\). In (2) it is redundant because \(Y/T\to\infty\). The summed losses are \(o(SL)\) by (3) and the choice of \(Y\). Markov's inequality together with (1) gives the asserted mass for all but \(o(S)\) offsets. Distinct private primes certify independence of the corresponding prime-valuation vectors. No independence of random residues is used.

The same proof works for any owner with \(\log p=o(L)\) and any fixed \(J>1\) on replacing \(T\) by \(\lfloor\min(p/2,n^J)\rfloor\): the smooth density is bounded below in terms of \(J\), and \(Y=SL/\log\log n\) has \(\log Y=O_J(\log n)\). The shared high-prime budget above is \(O(T\log p)=o(SL)\). In particular the [checked abc owner budget](factorial-owner-cofactor-independence-checked-abc.md) supplies this size condition for all actual owners, if that separate input is allowed.

## A single bank across all near-linear owners

There is a simultaneous result without using full abc. Let \(P_0=o(n\log n)\), and take all actual owners \(n<p\le P_0\). For each owner, use its smooth offsets as above and set its cutoff to \(2pP_0\). Then all but \(o(p)\) labels at that owner have simple primes of aggregate log weight \((\alpha-o(1))L\) above its cutoff, **private across all the owner families**, not just its own.

Indeed two distinct labels at owners \(p,q\) sharing any prime must have that prime divide
\[
                     (d_p q-d_q p)(d_p q+d_q p),
\]
by eliminating \((F+c)/|c|\) between the two identities for \(a p^2 M_a\). Both factors are nonzero: the fractions \(d_p/p,d_q/q\) are reduced and determine their labels, and both are positive. The absolute values are less than \(2pq\), so a prime greater than \(2pP_0\) cannot be shared. At each owner the smooth proportion is \(1-o(1)\), since \(\log T/\log y=1+o(1)\). The summed small and low-prime log weight is \(O(p\log n+2pP_0)=o(pL)\), by the same residue counts. Apply (1).

One can also take \(P_0=\kappa L\) for fixed \(0<\kappa<\alpha/8\) and still retain at least a proportion \(1-8\kappa/\alpha-o(1)\) of labels with a globally private valuation-one prime. At each owner the lost log weight is then at most
\[
               2\vartheta(2pP_0)+O_c(p\log n)
                   =(4\kappa+o(1))pL,
\]
while each label with no such private prime must account for at least \((\alpha-o(1))L\) of loss. This strengthens the [checked-abc near-linear bank example](factorial-owner-cofactor-independence-checked-abc.md#entire-cofactor-banks-across-all-near-linear-owners) using only the direct cyclic input. It remains an implication conditional on which actual square owners exist.

## Exterior offsets: the number of labels need not be bounded by the owner

Use \(d_a=p+a\), \(k_a=2p+a\), and retain \(Q\), \(M_a=(d_a^2Q-s)/a\), and \(Y_a=d_a^2F/(|c|a)\). The identity now reads \(p^2M_a=Y_a+s k_a\). For all smooth admissible offsets the transfer for (1) applies to \(u=sY_a/k_a\) and \(v=1+u=s p^2M_a/k_a\). In fact
\[
 \frac{d_a^2}{a k_a}=1+\frac{p^2}{a(2p+a)}\ge 1,
\]
and its logarithm is \(O(\log p)\) for \(a\ge1\); the numerator radical and exceptional-prime and denominator losses in the transfer are bounded by \(O_c(n+\log(p+T))\) for \(a\le T\). Thus (1) holds with that new error.

Let \(y=n/(\log n)^3\), take all \(y\)-smooth positive \(a\le T\), and put \(S=\Psi(T,y)\). Suppose that \(\log T=O((\log n)^2/\log\log n)\) and
\[
                    T\log(p+T)=o(SL).
 \tag{4}
\]
All offsets are admissible by the factorial valuation argument above, and \(p\nmid a\) since \(y<n<p\). At \(\ell\le n\), the implication \(\ell\mid M_a\Rightarrow \ell\mid |c|a k_a\) still holds. At \(\ell>n\), there are at most two residue classes of \(a\) for each \(\ell\), by the same quadratic congruence. Primes above \(T\) shared by distinct labels divide \(2p+a+b\); there are at most \(2T\) such sums, and each prime above \(T\) occurs in at most two labels. The summed shared high-prime weight is therefore \(O(T\log(p+T))\). For instance take \(Z=\sqrt{T\log(p+T)\,SL}\). Then \(Z/T\to\infty\), \(\log Z=O(\log(p+T))\) since \(p>n\), and the summed low and shared weight is \(O_c(S\log(p+T)+T\log(p+T)+Z)=o(SL)\). By Markov's inequality, all but \(o(S)\) labels retain \((\alpha-o(1))L\) of private valuation-one prime log weight above \(Z\).

This gives the following sizes, now independent of \(p\) as a cap on \(T\).

- For every fixed \(J>1\), if \(\log p=o(L)\), take \(T=\lfloor n^J\rfloor\); then \(S=(\rho(J)+o(1))T\). In particular, even an owner just above \(n\) forces arbitrarily high polynomial-size families of auxiliary cofactors with distinct private valuation-one primes.
- If \(\log p=O((\log n)^A)\) for fixed \(A\), one may take \(T\) up to the quasipolynomial upper endpoint in (2), now with \(T\) replacing \(p\) in that endpoint. The Dickman lower bound above gives \((S/T)L\gg(\log n)^B\) for every fixed \(B\), which verifies (4).
- With the separate [checked abc owner bound](factorial-owner-cofactor-independence-checked-abc.md), \(\log p=O_c(L/\log_3 n)\), one gets a uniform superpolynomial choice for *every* actual owner. Here \(\log_j\) means the \(j\)-fold iterated logarithm. Set \(w=(1-\varepsilon)\log_4 n/\log_5 n\) for fixed \(0<\varepsilon<1\), and \(T=\lfloor n^w\rfloor\). The same uniform smooth-number estimate applies, and the Dickman asymptotic yields \(S/T=(\log_3 n)^{-1+\varepsilon+o(1)}\), enough for (4). Only this uniform owner-size corollary invokes the separate abc input.

For a single family across owners \(n<p\le P_0=o(L)\), fix \(J>1\) and \(T=\lfloor n^J\rfloor\) at every owner. The determinant argument above has both nonzero factors, because \(p\nmid a\) makes \(d_a/p\) reduced. The factors now have absolute values below \(2P_0(P_0+T)\). At each owner the summed low weight through this cutoff is \(O_c(T\log n+P_0(P_0+T))=o(SL)\). Therefore all but \(o(T)\) labels per owner retain \((\alpha-o(1))L\) of valuation-one log weight private across *all* those owner families. For \(P_0=\kappa L\) and \(0<\kappa<\alpha\rho(J)/4\), the prime number theorem bounds the lost mass at each owner by \((4\kappa+o(1))TL\), so the surviving fraction with a globally private valuation-one prime is at least \(1-4\kappa/(\alpha\rho(J))-o(1)\).

The exterior construction gives more distinct auxiliary cofactors from each owner. It does not rule out any owner or prove fixed-shift squarefree infinitude.
