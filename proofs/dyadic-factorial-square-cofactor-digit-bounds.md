# Effective binary-complexity constraints on actual square cofactors

*AI-assisted proof note. These are necessary digit bounds for actual quotients. They do not assert that any fixed shifted sequence contains infinitely many squarefree terms.*

Let \(w_\pm(x)\) be the least number of terms in a signed binary expansion of an integer \(x\), permitting signs \(\pm1\). For ordinary binary weight write \(w_+(x)\). There are three complementary bounds.

## A fixed low 2-adic mask forces many cofactor digits

Suppose \(N\equiv c\bmod 2^M\), \(M>v_2(c)\), and an odd \(D>1\) divides \(N\) but not \(c\). Set \(Q=N/D\). Every signed binary expansion of \(Q\) has at least
\[
 \left\lceil\frac{M-v_2(c)}{\lfloor\log_2(2D+|c|)\rfloor}\right\rceil
\]
terms with exponents less than \(M\), after combining repeated exponents (which never increases their number). This applies with \(D=p^2\) for actual odd square primes of \(2^n+c\), taking \(M=n\), and of \(n!+c\), taking \(M=v_2(n!)=n-O(\log n)\). In particular an actual square-prime owner \(p\le n^C\) forces \(\gg_C n/\log n\) signed binary cofactor digits in either family, with \(c\) fixed. It also applies to either Aurifeuilian limb \(2^r\pm2^{(r+1)/2}+1\), taking \(M=(r+1)/2,\ c=1\).

Combine opposite signs, and replace two identical same-sign powers by the next power. A final expansion has distinct exponents, and for an integer its smallest exponent is nonnegative, since it is its 2-adic valuation. Let \(t=v_2(c)\), the first exponent of the cofactor, and follow the increasing exponents below \(M\), using \(M\) as a sentinel. At a gap \(u-t\) between successive entries (reusing \(t\) for the current exponent), put \(S\) equal to the signed sum of the powers through \(t\). Then \(D S-c\equiv0\bmod2^u\); it is nonzero since \(D\nmid c\), and
\[
 |D S-c|\le D(2^{t+1}-1)+|c|\le (2D+|c|)2^t.
\]
Therefore each gap is at most \(\lfloor\log_2(2D+|c|)\rfloor\). Adding the gaps proves the bound. An odd prime divisor of either family cannot divide \(c\) in the dyadic case, and for a fixed \(c\), any factorial owner with \(p\mid c\) is a fixed prime handled separately.

## Coupled digit bounds for the dyadic product

Suppose \(2^n+c=p^2Q\) with fixed nonzero integer \(c\) and \(p\) odd, \(Q>0\). For \(c>0\), once \(p>2^{1+\lfloor\log_2 c\rfloor}\) and \(n\) is large, the ordinary weights satisfy
\[
             w_+(p)^2 w_+(Q)\ \ge\ n-\lfloor\log_2 p\rfloor+1 .
\]
In fact the product expansion has \(U=w_+(p)^2w_+(Q)\) positive powers. Under binary carries every input term eventually reaches a target 1-bit at an exponent at most \(U-1\) larger: its branch rises once at each merge, with at most \(U-1\) merges. Because \(p,Q\) are odd, each exponent in \(p\) occurs among the input terms. Its top exponent lies above the bottom bits of \(c\), so it must reach the top bit at \(n\).

There is also a fully effective signed bound without \(c>0\):
\[
 a+b+1 \ \ge\ 
 \frac{\log\log p-O_c(\log\log\log(3p))}{\log 5},
 \qquad a=w_\pm(p),\quad b=w_\pm(Q)
 \tag{2}
\]
for large \(p\). Here is one way to certify it without logarithmic forms or height restrictions on the representations. Expand the exact equation in \(d=a+b+1\) integer exponent variables \(\mathbf z=(u_i,v_j,n)\). The exponent forms on the left are \(u_i+u_j+v_k\), and on the right \(n,0\), with a fixed coefficient \(c\) at 0. Let \(L=\lceil\log_2(a^2b+|c|+2)\rceil\). At the actual solution, group terms into blocks separated by exponent gaps at least \(L\). Every block sums to zero after moving both sides to the left: at any such gap the lower terms have absolute total smaller than the next power of two, while divisibility by that power follows from the higher terms. This argument works after a common multiplication if some exponents are negative.

Form a system of linear equations fixing the exponent differences within each block, to their actual values. Each matrix row is the difference of two exponent forms, of Euclidean norm \(<5\). Each right-hand side is bounded by \(U_0=(a^2b+1)L\). Any coordinate form \(n\) or difference \(u_i-u_j\) in the rational row space takes at this solution a value of absolute magnitude at most \(2d5^dU_0\): select a nonsingular integer minor for independent rows and use Cramer's rule and Hadamard on coefficients expressing the form, of norm at most \(\sqrt2\), in that row basis.

Parametrize the affine integer solution set by an integral basis of its kernel lattice, and replace the free parameters by Laurent monomials. Every block is then identically zero, so the equation is a formal Laurent-polynomial identity \(2^{n_0}\mathbf T^{\mathbf k}+c=P(\mathbf T)^2R(\mathbf T)\). If \(\mathbf k=0\), \(n\) is in the row space and is bounded as above. Otherwise the binomial is squarefree in the Laurent ring, so \(P\) is a Laurent unit. In the original signed sum for \(p\), just one block of terms with identical characters on the kernel can have a nonzero combined coefficient. Differences of its \(u_i\) lie in the row space. After factoring its smallest power of 2, the coefficient is an integer of magnitude at most \(a\,2^{2d5^dU_0}\), and the odd prime \(p\) divides it. In either case \(\log p\ll_c d^4 5^d\log(d+2)\) (when the \(n\) bound applies use \(p^2\le2^n+c\)). Taking logarithms gives (2).

The separate [torus theorem](dyadic-square-owners-sparse-factor-torus.md) covers representations in a fixed set of rational \(S\)-units and rules out a single sparse cofactor for primes below a near-root exponential threshold. The elementary gap bounds here instead give explicit growth rates in the low and polynomial prime ranges.
