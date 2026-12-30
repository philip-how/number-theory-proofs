# Disjoint actual companion supports and many large-order rational primes

Companion to [fixed-shift actual companion ray lattice](fixed-shift-actual-companion-ray-lattice.md) and its [exact determinant formula](fixed-shift-ray-lattice-exact-determinant.md), 30 December 2026. This variant makes the fresh rational prime supports of the different rows disjoint. It obtains a numerical lower bound on the number of distinct rational large-order companions, without taking conjugate prime classes.

Keep the hypotheses and notation of §1 of the fixed-shift lattice: fixed positive odd \(c\), actual \(n_0=um_0\) with \(u\ge2\), \(p\nmid2uc\) exact depth \(h\), chosen irreducible \(f\mid T^u+c\), \(K=\mathbf Q(\theta)\) of degree \(d\), and \(\beta_m=2^m-\theta\). Let \(r_1,r_2\) be the signature of \(K\). Freeze any finite original rational bank by a positive period \(D\) as in that theorem; in particular \(H_0=v_p(2^D-1)>h\). Take \(d\) seed rows
\[
m_i=m_0+D i,\qquad a_i=2^{m_i},\qquad 1\le i\le d .
\]
All are actual exact-depth-\(h\) rows with the same original owner orientation.

Enlarge the bank to contain all rational primes dividing the \(d\) full seed rows \(a_i^u+c\) and the fixed integer
\[
B_*=\prod_{1\le i<j\le d}(2^{u(m_j-m_i)}-1).
\]
Choose a positive translation period \(T\) divisible by \(\operatorname{ord}_{q^{E_q+1}}2\) for every odd prime in this enlarged bank, where \(E_q=\max_i v_q(a_i^u+c)\), and also by the original period \(D\). Then for every integer \(k\ge1\) the translated rows \(m_i'=m_i+Tk\) preserve the exact seed row valuations at all these primes (2 is absent), and preserve the ideal valuations of their factors \(\beta_{m_i'}\) there. The latter follows from the same integral difference argument as in the fixed-shift theorem, since \(E_q\) bounds the norm valuations of every factor and \(2^{Tk}-1\) is divisible by \(q^{E_q+1}\). Thus
\[
\delta_i=\frac{\beta_{m_i'}}{\beta_{m_i}}\in O_K
\qquad(1\le i\le d)
\]
has principal ideal consisting only of fresh actual oriented prime factors outside the entire enlarged bank. Each such rational factor arises from a unique degree-one ideal in the corresponding row, with its full actual depth, because the bank contains the primes dividing \(2uc\). Furthermore the fresh rational supports for the \(d\) rows are pairwise disjoint. If \(q\) divides both translated full rows then, since \(c\not\equiv0\pmod q\) outside the bank, their difference gives \(2^{u(m_j-m_i)}\equiv1\pmod q\); hence \(q\mid B_*\) and was frozen.

Put \(X_i=a_i/(a_i-\theta)\in K\), and \(Y=2^{Tk}-1\). The vectors of principal local logarithms at \(p\) satisfy
\[
\log\delta_i=\log(1+X_i Y)=Y X_i+O(Y^2)
\]
as an analytic expansion in the finite algebra \(K\otimes\mathbf Q_p\) near zero. The \(d\) elements \(X_i\) form a basis. Indeed if \(\sum_i b_i a_i/(a_i-\theta)=0\), multiply by \(\prod_i(a_i-\theta)\); this is a polynomial in \(\theta\) of degree at most \(d-1\), so all coefficients vanish by its minimal degree \(d\). Evaluation of the resulting zero polynomial at \(a_i\) shows \(b_i=0\), since the \(a_i\) are distinct and nonzero. The same argument works over \(\mathbf Q_p\) in \(K\otimes\mathbf Q_p\), where \(\theta\) still has minimal annihilating polynomial of degree \(d\). Thus the logarithmic vectors have a nonzero determinant with leading term \(Y^d\det(X_1,\ldots,X_d)\); for all sufficiently high fixed values \(v_p(Y)\) they span a full lattice in the local logarithmic lattice \(V=\prod_{P\mid p}pO_{K_P}\) with a bounded index independent of the ray level.

For precision the index here can be bounded explicitly. In embedding coordinates in an unramified splitting extension at \(p\), write the distinct roots \(\theta_j\). Exactly one root coordinate has \(v_p(a_i-\theta_j)=h\) for every seed \(i\), all others zero; all roots pairwise differ by units. The determinant of the matrix \(a_i/(a_i-\theta_j)\) is the ordinary Cauchy determinant times \(\prod_i a_i\). Its valuation is
\[
D_X=H_0\,\frac{d(d-1)}2+\sum_{j=1}^{d-1}v_p(j!)-dh,
\tag{1}
\]
since \(v_p(a_i-a_{i'})=H_0+v_p(i-i')\) by LTE, and the Cauchy denominator has exactly \(dh\) valuation. Embedding coordinates have unit determinant relative to an integral basis by the unramified power-order argument. Multiply the distinguished root row by \(p^h\); the \(X\) matrix is then integral and its determinant has valuation \(D_X+h\ge0\). For \(\nu=v_p(Y)\) with \(\nu-h>D_X+h\) and \(\nu>h\), the normalized log matrix divided by \(Y\), with the same row scaling, differs from the scaled \(X\) matrix by entries of valuation at least \(\nu-h\). Indeed all higher log terms at the distinguished place have valuation at least \(\nu-h\) in the scaled, divided matrix, using \(v_p(l)\le l-2\) for \(l\ge2\) and odd \(p\); at other places they have valuation at least \(\nu\). Therefore the determinant of the log matrix has exact valuation \(d\nu+D_X\) in an integral basis. In the basis of \(V\) this gives the explicit index bound
\[
C_0=d\nu+D_X-d.
\tag{2}
\]
Choose any fixed \(\nu=v_p(2^T-1)+j\) with \(j\ge0\) satisfying the above inequalities, and take \(k\) with \(v_p(k)=j\). This is a positive-density progression union, and all rows in each such translated pattern retain the same bound (2).

The actual weighted prime ideals in the \(d\) principal ratios therefore generate a subgroup of \(\operatorname{Cl}_{p^L}(K)\) containing the image of \(p^{C_0}V_L\), exactly as in the prior lattice theorem. In the local quotient this contains \(r_2+1\) cyclic factors of order \(p^{L-1-C_0}\) whenever \(L>C_0+1\), by Dirichlet unit rank and elementary divisors. Put \(b=L-1-C_0>0\). At least \(r_2+1\) of the actual weighted \(p\)-primary prime class generators must have order at least \(p^b\): otherwise multiplication by \(p^{b-1}\) kills all except fewer than \(r_2+1\) generators, so the resulting finite abelian \(p\)-group needs fewer than \(r_2+1\) generators, whereas it contains an elementary abelian subgroup of rank \(r_2+1\) from those large cyclic factors. Every subgroup of a finite abelian \(p\)-group generated by \(s\) elements has elementary rank at most \(s\), by its invariant factors. These generators correspond to **distinct rational primes**, since within each row their supporting ideals are unique and across the rows the fresh supports are disjoint. Thus on every pattern in the indicated positive-density set, for every \(L>C_0+1\), at least \(r_2+1\) distinct fresh rational companions have weighted ray class order at least \(p^{L-1-C_0}\). The choices may depend on \(L\); each row retains the original exact owner depth \(h\).

This is a lower bound on actual companion support subject to a ray-order condition, not on the number of repeated companions. It allows all fresh prime factors to occur exactly once, so it does not exclude a singleton depth-two owner.
