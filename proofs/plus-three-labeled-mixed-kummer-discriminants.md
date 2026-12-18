# Labeled mixed Kummer discriminants encode the exact square-owner depth

*AI-assisted research note. This computes the invariant that detects an owner at a given prime. It does not bound where the label lies for fixed \(+3\).*

Let \(p>3\), \(j\ge1\), \(F=\mathbb Q(\zeta_{p^j})\), and let \(\mathfrak p\) be its unique prime above \(p\). For integer labels \(A,B\) with \(p\nmid AB\), set
\[
 K_{A,B}=F\big((2^A(-3)^B)^{1/p^j}\big),\qquad
 w=v_p\big(A\log(2^{p-1})+B\log(3^{p-1})\big),\qquad
 t=\max(0,j+1-w).
\]
Interpret \(t=0\) if the logarithm vanishes. The global degree is \(p^j\). At \(\mathfrak p\) the local degree is \(p^t\), all of it ramified; in particular \(t=0\) means complete splitting at \(\mathfrak p\). The exact global relative discriminant is
\[
 \mathfrak d_{K_{A,B}/F}
     =(6\mathcal O_F)^{p^j-1}
      \mathfrak p^{\,p^{j-t}\, 2(p^{2t}-1)/(p+1)} .
\]
In particular, on a tame row \(2^n\equiv-3\bmod p\) with \(1\le n<p\), take \(A=n,B=-1\); then \(w=v_p(2^n+3)\). For \(j=1\) a square owner is exactly the label where the factor \(\mathfrak p^{2(p-1)}\) is absent. The local degree and discriminant exponents at higher levels encode the depth, down to the precision of that level. At fixed \(j\) the same formulas at \(\mathfrak p\) apply when one label is divisible by \(p\) and the other is not; the factors at 2 or 3 must then be adjusted.

## Canonical local field at each depth

Here write \(F_j=\mathbb Q_p(\zeta_{p^j})\). A \(\mathbb Q_p\)-unit that is not a \(p\)-th power, after dividing by its Teichmüller factor, lies in \(1+p\mathbb Z_p\) with exact first depth 1. Its pure \(p\)-th root generates an Eisenstein extension of degree \(p\): shift the monic binomial by 1. This extension is nonnormal because normality would force it to contain \(\zeta_p\), of degree \(p-1\). Thus no such unit becomes a \(p\)-th power in the abelian field \(F_j\).

More generally the rational unit classes modulo \(p^j\)-th powers inject into the corresponding quotient for \(F_j\). If \(x^{p^j}=u\) with \(x\in F_j\), first infer \(u=y^p\) in \(\mathbb Q_p\). Multiply \(x\) by an appropriate \(p^j\)-th root of unity to get \(x^{p^{j-1}}=y\) and iterate. Each step uses the impossibility just proved and the available roots of unity in \(F_j\). With the logarithm on principal units, the order of the class of \(u=2^A(-3)^B\) is therefore \(p^t\), since the normalized logarithm has valuation \(w\).

In fact the local field is literally the same for every label of a given depth:
\[
 L_{j,t}=F_j\big((1+p)^{1/p^t}\big).
\]
To see this, principal units of \(\mathbb Q_p\) are generated topologically by \(1+p\), and the class of normalized \(u\) is the class of \((1+p)^{p^{j-t}b}\) for an integer \(b\) prime to \(p\) when \(t>0\). Such a power gives the same Kummer extension. This cyclic extension of degree \(p^t\) is totally ramified: its unique degree-\(p\) subextension, if nontrivial, cannot be unramified, because any unramified extension of \(F_j\) lies in \(F_j\mathbb Q_p^{\mathrm{ur}}\), an abelian extension of \(\mathbb Q_p\). The nonnormal pure \(p\)-th root field of \(1+p\) cannot lie there. A nontrivial unramified quotient of a cyclic \(p\)-group would contain that degree-\(p\) subextension.

## Exact conductor and discriminant at every depth

The numerical local discriminant for this radical tower is the unit case of [Viviani, *Ramification groups and Artin conductors of radical extensions of the rationals*, Theorems 5.5 and 5.15 in the arXiv version](https://arxiv.org/pdf/math/0409533). The argument below derives it independently and applies it to labeled mixed fields.

Every character of exact order \(p^s\) of \(\operatorname{Gal}(L_{j,t}/F_j)\), for \(1\le s\le t\), has conductor exponent \(2p^{s-1}\). We give the calculation using the standard conductor–discriminant and Artin induction formulas (e.g. [Neukirch, *Algebraic Number Theory*, Chapter VII, §11](https://www.math.utoronto.ca/~ila/Neukirch_Algebraic_number_theory.pdf#page=535)).

First take the cyclotomic base \(F_s\), and let \(E_s=\mathbb Q_p((1+p)^{1/p^s})\). The shift by 1 of the defining binomial is Eisenstein, so the pure field has discriminant exponent \(s p^s\) by the derivative. Its permutation representation over \(\mathbb Q_p\) is the space on the \(p^s\) roots; translations are cyclic of order \(p^s\), and the full affine group acts since the local Kummer degree over \(F_s\) is \(p^s\). Fourier decomposition of the translation action gives the subspace of characters of order at most \(p^{s-1}\), which is the permutation representation for \(E_{s-1}\), and the primitive-order subspace, which is induced from a primitive character \(\chi_s\) over \(F_s\). Indeed the units permute the primitive translation characters transitively, with stabilizer the translation subgroup, and there is one Fourier basis vector for each such character. Thus the primitive-order subspace has Artin conductor exponent \(s p^s-(s-1)p^{s-1}\). Subtract the cyclotomic discriminant exponent \(p^{s-1}(s(p-1)-1)\) of \(F_s/\mathbb Q_p\) in the induction formula (residue degree one). The latter exponent also follows from differentiating \((X^{p^s}-1)/(X^{p^{s-1}}-1)\) at \(\zeta_{p^s}\). The difference is \(2p^{s-1}\).

To pass to \(F_j\), every nontrivial character \(\eta\) of \(F_j/F_s\) has conductor at least \(p^s\) over \(F_s\). The unique degree-\(p\) step \(F_{s+1}/F_s\) has lower and upper break \(p^s-1\): on the uniformizer \(\zeta_{p^{s+1}}-1\) any nonidentity automorphism changes it by an element of valuation \(p^s\). Higher-order characters have conductor at least that of an order-\(p\) power. Since \(p^s>2p^{s-1}\), each nontrivial twist \(\chi_s\eta\) has the conductor of \(\eta\). Inducing the restriction of \(\chi_s\) back from \(F_j\) gives the direct sum of \(\chi_s\eta\) over all \(\eta\). Its Artin conductor is \(2p^{s-1}+v_{F_s}(\mathfrak d_{F_j/F_s})\) by the twist calculation and the conductor–discriminant formula. Subtract that discriminant term in the induction formula; the residue degree is again one. The restriction still has order \(p^s\), by the proved Kummer degree over \(F_j\). This proves the conductor assertion.

Summing these exponents over characters gives the local discriminant exponent
\[
 \sum_{s=1}^t \varphi(p^s)\,2p^{s-1}
      =\frac{2(p^{2t}-1)}{p+1}.
\]
Globally the degree is \(p^j\) from the valuations of \(2^A(-3)^B\) at primes above 2 and 3, since the cyclotomic field is unramified there and \(p\nmid AB\). Each of those primes is totally tamely ramified of degree \(p^j\), with different exponent \(p^j-1\). Other primes outside \(p\) are unramified, by unit Kummer theory in residue characteristic prime to \(p\). The prime \(\mathfrak p\) has \(p^{j-t}\) primes above it, all of residue degree one. The local exponents therefore sum to the global exponent claimed.

## What can be read from the label

If \(p\) is ordinary for base 2, let
\(\lambda=\log(3^{p-1})/\log(2^{p-1})\in\mathbb Z_p\). Among labels \(B=-1,\ A\bmod p^j\), the split label is exactly \(\lambda\bmod p^j\), and the degree \(p^t\) occurs at \(\varphi(p^t)\) labels for \(t>0\). The discriminant exponent at the unique prime above \(p\) increases strictly with \(t\). But its **unlabeled** spectrum does not reveal which index is \(\lambda\), or whether that index satisfies the separate tame condition. Indeed the [integer shift comparison](plus-three-kummer-invariant-owner-masks.md) replaces \(\lambda\) by \(t_0\lambda\) when the shift becomes \(3^{t_0}\), while preserving the pure tower and the full two-radical compositum at levels prime to \(t_0\). Even for interior labels \(p\nmid AB\) the largest ratio of global root discriminants is only \(p^{2p(1-p^{-2j})/(p^2-1)}=1+O(\log p/p)\), from the displayed exact exponent and the common global degree. A coarse height or discriminant estimate does not identify the label. Controlling that label across high primes for fixed \(c=3\) remains open.
