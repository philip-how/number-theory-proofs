# Many full summands in shifted factorial cofactors: a logarithmic Vojta consequence

*AI-assisted proof note, using the [independently checked truncated Vojta theorem](https://math.mit.edu/~drew/vojta/). The constant below is not evaluated, and this note is not itself formalized.*

For every fixed \(k\ge2\) there exists \(\zeta_k>0\) with the following property. Let \(c\ne0\) be fixed, \(B\ge1\) be a powerful integer, and
\[
 n!+c=B(S_1+\cdots+S_k)
\]
with nonzero integer \(S_i\). Outside any fixed finite set of primes, suppose every prime dividing \(S_i\) has valuation at least \(d_i\), with \(\sum_i 1/d_i<\zeta_k\). There are no large solutions whenever \(B\nmid c\), **with arbitrary signs and cancellations**, or whenever the signed tuple \((n!,c,-B S_1,\ldots,-B S_k)\) has no zero proper subsum. In particular it covers all signed decompositions at actual rough square multipliers \(B>1\), without an imposed size cap. For positive summands the nondegeneracy condition is automatic also when \(c<0\). The more precise [two-summand bound](factorial-two-term-radical-rigidity.md) needs only \(1/d_1+1/d_2<1\) and has no nondegeneracy qualification. Neither result is a squarefreeness theorem.

## 1. A weak many-term radical bound

For every fixed \(m\ge3\), there are constants \(A_m>0,C_m\) such that every nondegenerate rational tuple \(\mathbf a=(a_1,\ldots,a_m)\) of nonzero terms with \(\sum a_i=0\) satisfies
\[
 h([a_1:\cdots:a_m])\le A_m\,\mathcal R(\mathbf a)+C_m,                       \tag{1}
\]
where \(\mathcal R(\mathbf a)=\sum_p\log p\) over primes at which the valuations of the \(a_i\) are not all equal. The proof uses no claim of the sharp coefficient one in (1).

Normalize \(a_m=1\) projectively. The ratios are points of the fixed hyperplane \(t_1+\cdots+t_{m-1}+1=0\) in the torus. Every irreducible subvariety \(W\) of this hyperplane containing a nondegenerate point has finite stabilizer in the torus. Indeed if a positive-dimensional subtorus stabilized \(W\), restrict the displayed equation to its translate through that point. Group the summands by their characters on the subtorus, counting the constant term as a trivial character. The grouped coefficients must vanish by the linear independence of distinct characters. Two different groups would give a zero proper subsum. If there is only one group its character is trivial because it includes the constant term; then the subtorus acts trivially in every ambient coordinate, impossible. By [Abramovich's theorem on subvarieties of semiabelian varieties, Theorem 3](https://www.numdam.org/item/CM_1994__90_1_37_0/), such \(W\) is of logarithmic general type.

Take a smooth projective resolution \(X\) of the closure of \(W\) in a projective toric compactification. Arrange that the reduced preimage \(D\) of the boundary has normal crossings. Exceptional divisors lying over the interior torus are not included in \(D\) merely because they are exceptional. The line bundle \(K_X+D\) is big by log general type. Choose an ample height \(h_A\) on \(X\), dominating the coordinate height up to a fixed factor and constant. By the big-divisor criterion, for some \(\eta>0\), \(K_X+D-2\eta A\) is rationally equivalent to an effective rational divisor. Off that divisor its height is bounded below. Apply the checked truncated Vojta inequality with allowance \(\eta\) to the lifts of smooth points. One obtains
\[
                  \eta h_A\le N_D^{(1)}+O_W(1)
\]
off a fixed proper closed subset. Work over a fixed field of definition if necessary, so the discriminant allowance is fixed. At a good prime where all torus ratios are units, reduction of the lift is not on \(D\): the resolution morphism extends outside finitely many primes and \(D\) lies above the toric boundary. Therefore \(N_D^{(1)}\le \mathcal R(\mathbf a)+O_W(1)\), giving the required height bound there.

The removed closed sets, together with the singular locus where lifting was not used, map to proper subvarieties of \(W\). Over a fixed finite extension we may treat their geometric components individually. Components lying entirely in zero-proper-subsum loci have no nondegenerate points to consider. All others again have finite stabilizer by the character argument. Induction on dimension and the finite set at dimension zero give a finite collection of constants, starting from the fixed hyperplane; take the maximum. This proves (1). This argument is a weak Vojta consequence for unit equations, not a subexponential count of all solutions for a prescribed multiplicative group.

## 2. Application to full summands

If \(B\nmid c\), choose a zero subsum containing \(n!\) with the fewest terms. It is nondegenerate: a proper vanishing subsum either contains \(n!\) already or can be removed to give a smaller one containing \(n!\). It must contain \(c\), because otherwise \(B\mid n!\), which together with \(B\mid n!+c\) would give \(B\mid c\). Thus the chosen subtuple contains both fixed initial terms and a nonempty subset of the \(B S_i\); discard the other summands. If the full tuple was already nondegenerate, take it as it is.

For the retained subtuple let \(N=n!+c\), \(H=\max(n!,|c|,\max_i|B S_i|)\), and \(\theta=\sum_i1/d_i\), with the index \(i\) now ranging over the retained terms. For the tuple of length \(m\le k+2\), its integer gcd divides the fixed \(c\), so its height is \(\log H-O_c(1)\). Its log radical is bounded by the prime supports of \(n!,c,B,S_1,\dots,S_k\), giving
\[
 \mathcal R(\mathbf a)
 \le O_{c,\mathcal S}(n)+\log B+\sum_i (1/d_i)\log |S_i|
 \le O_{c,\mathcal S}(n)+\theta\log H+(1-\theta)\log B .
\]
Here \(\mathcal S\) is the finite set where fullness is not required. Ordinary checked abc on \(n!+c\) gives \(B=N^{o(1)}\) for powerful multipliers (see [the radical reduction](factorial-all-size-cofactor-classification-abc.md#1-a-radical-reduction-for-powerful-multipliers)), and \(H\ge n!\), so the last term and \(O(n)\) are \(o(\log H)\). Taking \(\zeta_k=\min(1,1/(2\max_{3\le m\le k+2} A_m))\), (1) contradicts \(\theta<\zeta_k\) for all large \(n\). The same proof permits arbitrary \(B\) whenever \(\log B=o(\log H)\).

For positive summands and \(c<0\), \(n!\) is the only positive term, so no proper subsum vanishes. In particular no assumption on the sign of the original signed summands is needed in the rough-owner case \(B\nmid c\); only the selected block containing \(n!\) and \(c\) matters.
