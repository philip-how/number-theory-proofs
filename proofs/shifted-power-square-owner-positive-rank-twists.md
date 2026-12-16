# A prescribed positive-rank twist from an actual shifted-power square

*AI-assisted proof note.* Fix \(q\ge2,\ c>0\) with \((q,c)=1\). For \(N=q^n+c\) and an actual square divisor \(Q^2\mid N\), put \(J=N/Q^2\). For any positive integer \(t\) with \(B=Jt^2-Q^2\ne0\), write
\[
 B^2+4ct^2=D y^2,\qquad D>0\ \text{squarefree}.
\]
If \(D>1\), for sufficiently large \(n\) the real quadratic twist
\[
 E_D:\quad Y^2=X(X-cD)(X+q^nD)
\]
has positive rank, with an explicit rational point in the prescribed full-2-descent class \((-cq^n,-c,q^n)\). In particular this applies to every adaptive multiplier in the [relative quartic bound](shifted-power-direct-quartic-arbitrary-base.md). This is a necessary condition for an actual square owner, not a rank upper bound or a count of such owners.

## Exact point and its class

Put
\[
 W=B/y,\qquad V=(Jt^2+Q^2)/y,\qquad z=2t/y .
\]
Then \(D=W^2+cz^2=V^2-q^n z^2\), since \((Jt^2+Q^2)^2-(Jt^2-Q^2)^2=4Nt^2\). Take
\[
 X=-cq^n z^2,\qquad Y=cq^n zVW .
\]
The other factors are \(X-cD=-cV^2\) and \(X+q^nD=q^nW^2\). Thus the point lies on \(E_D\) and none of its three factors vanish. For large \(n\), the nonsquare property below in fact rules out \(B=0\) for any such \(t\), because \(Jt^2=Q^2\) would make \(N=(Q^2/t)^2\). In the standard [full rational 2-torsion descent](https://doi.org/10.1016/j.aim.2005.06.005), the three functions given by subtracting the roots record the squareclasses, yielding \((-cq^n,-c,q^n)\) in that order.

The integral identities also give local conditions. If a prime \(\ell\mid D\) does not divide \(2cqt\), then \(-c\) and \(q^n\) are squares modulo \(\ell\). For \(q=2,c=3\) and \(t\) dyadic, this applies to all \(\ell\mid D\) outside \(6\); for odd \(n\) it gives \(\ell\equiv1,7\bmod24\). No splitting assertion of this kind is needed at primes dividing \(t\).

## The point is outside the torsion image

A nonzero point of order two is the double of a rational point only if its two nonzero root differences are squares (the same full-2-torsion descent criterion). At the two lower roots one difference is negative. At the positive root \(cD\), the two differences are \(cD\) and \(ND\). If \(cD\) is a square and \(D>1\), then \(D=\operatorname{sf}(c)>1\); since \((c,N)=1\), the product \(ND\) cannot be a square. Thus there is no rational point of order four. Odd-order torsion lies in \(2E_D(\mathbb Q)\), so the only possible torsion images in the descent map are those of the four points of \(E_D[2]\).

The origin and the positive-root point have positive first squareclass, unlike our point. At the root \(0\) the triple is \((-cq^n,-cD,q^nD)\), which would match only for \(D=1\). Here the class of the vanishing factor is replaced, as usual, by the product of the two root differences. At the negative root the first and second classes are \(-q^nD\) and \(-ND\). Equality would require \(D=\operatorname{sf}(c)\) and then \(N\) to be a square. For all large \(n\), \(q^n+c\) is nonsquare: if \(q^n\) is square, use the growing gap between consecutive squares. Otherwise write \(n=2k+1\), \(q\) nonsquare. A putative square would give a reduced fraction \(y_0/q^k\) approximating \(\sqrt q\) with error \(O(q^{-2k})\), with denominator supported only on the primes of \(q\) (reduced since \((c,q)=1\)). [Ridout's theorem](https://doi.org/10.1112/S0025579300001182) makes the exceptions finite. For \(q=2,c=3,n\ge3\), \(N\equiv3\bmod8\) already suffices.

Thus the explicit point even has nonzero image modulo twice the rational points and the rational torsion, proving the rank assertion without any classification of odd-order torsion.

## Many distinct twists from one polynomial-size owner

Fix \(A>0\) and suppose \(Q\le n^A\). For any positive \(t\) with \(t^2J\ge2Q^2\), the positive root of \(T^2+BT-ct^2\) is at most \(2c/J<1\) for large \(n\), since \(J\) is exponential. Thus its discriminant is not square and \(D>1\).

Fix \(0<\tau<1\), and take prime \(t\in[\exp(n^\tau),2\exp(n^\tau)]\). The resulting \(D\) are all distinct for large \(n\). Indeed put \(a=t^2\), \(B_a=aJ-Q^2\). If distinct \(a,a'\) give the same \(D\), and \(D y_i^2=B_i^2+4ci\) at \(i=a,a'\), then
\[
 \sqrt D(a'y_a-a y_{a'})=(a-a')Q^2+O_c(\max(a,a')/J)
\]
by subtracting the two small differences \(\sqrt{B_i^2+4ci}-B_i=O_c(1/J)\). The quadratic norm of \((a-a')Q^2+\sqrt D(a'y_a-a y_{a'})\) is a nonzero integer (since \(D\) is nonsquare and \((a-a')Q^2\ne0\)). Its absolute value is \(O_c(\max(a,a')^2 Q^4/N)=o(1)\), a contradiction. Thus one polynomial-size square owner forces \(\gg \exp(n^\tau)/n^\tau\) distinct squarefree twist parameters, each with the same specified non-torsion descent class. The parameters can be enormous and dependent; this construction does not contradict any known rank-distribution theorem.


One limitation is worth making explicit. The trivial owner \(Q=1\) is available at every \(n\), so the mere abundance of positive-rank twists in this construction cannot distinguish a nontrivial prime-square hit. For free **rational** multiplier \(t\), the owner \(Q\) can even be absorbed by \(t\mapsto t/Q^2\), since
\[
 (Jt^2-Q^2)^2+4ct^2
 =Q^4\bigl((N(t/Q^2)^2-1)^2+4c(t/Q^2)^2\bigr).
\]
What an actual prime-square owner supplies is the specified twist and non-torsion class on its own constrained multipliers, not an unconditional rank-density obstruction.
