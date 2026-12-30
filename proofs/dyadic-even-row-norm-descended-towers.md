# Norm-descended unramified banks for even dyadic rows

*AI-assisted proof note, 30 December 2026. The arguments passed a separate AI proof audit; no human or Lean verification is claimed. This is a degree-reduction and fixed-degree class-tower construction using actual parity kernels; it is not an exclusion of even-depth square owners.*

Let \(D_n=\operatorname{sf}(2^n+1)\) denote the positive product of primes occurring to odd valuation; thus \((2^n+1)/D_n\) is an integer square. All ideal class groups below are ordinary (not narrow). We credit the earlier [full norm-twisted quadratic bank](fermat-norm-twisted-kummer-unramified-ranks.md), especially its pairing of opposite roots in Sec. 9, and the [odd-row tower construction](dyadic-kernel-explicit-infinite-class-towers.md), which norms radicands to subfields of a split dyadic decomposition field. In the even-row construction here, grouping opposite roots first produces elements congruent to 1 modulo 4. This allows norm descent to arbitrary subfields of the indicated cyclotomic fields, including fields totally ramified at 2, and gives fixed-degree towers for actual Fermat seeds and prime-rank rows. No priority claim is made for general unramified Kummer extensions or existence of infinite class-field towers.

## 1. A packet theorem with no prime-support restriction

Fix an integer \(b\ge1\) with \(2^b\mid n\). Put
\[
 E=\mathbf Q(\zeta_{2^b}),\qquad B=2^{n/2^{b-1}},\qquad
 H\subseteq E,\qquad h=[H:\mathbf Q],\qquad K=H(\sqrt{D_n}),
\]
where \(H\) is any subfield, possibly \(\mathbf Q\) itself. Then \([K:\mathbf Q]=2h\), and
\[
 \boxed{\operatorname{2\!-rank}\mathrm{Cl}(K)\ge h-1.}\tag{1}
\]
The rank in (1) is supplied by an explicit elementary multiquadratic unramified extension of degree exactly \(2^{h-1}\).

Indeed \(4\mid B\), because \(2^b\mid n\), and the elements
\[
  \beta_j=1-B\zeta_{2^b}^{j}\qquad(j\bmod2^b\text{ odd})
\]
have product \(\Phi_{2^b}(B)=2^n+1\). This is equivalently the packet factorization of a larger cyclotomic bank obtained by grouping opposite roots repeatedly. Let \(G=\mathrm{Gal}(E/\mathbf Q)\) and \(J=\mathrm{Gal}(E/H)\). For each of the \(h\) orbits \(c\) of \(J\) on the primitive-root labels, define
\[
 \gamma_c=\prod_{j\in c}\beta_j\in H.
\]
These are the relative norms of the \(\beta_j\). They are algebraic integers, are congruent to 1 modulo \(4\mathcal O_H\), and their product is \(2^n+1\).

Every odd prime \(p\mid2^n+1\) is unramified in \(E\), and the reduction of a root of unity of order \(2^b\) retains its exact order. At a prime of \(E\) over \(p\), the primitive roots remain distinct; precisely one \(\beta_j\) vanishes, to exactly \(v_p(2^n+1)\), by the product equality. Moreover, the vanishing gives a primitive \(2^b\)-th root in \(\mathbf F_p\) (it is the inverse of \(B\bmod p\)). Thus \(p\equiv1\bmod2^b\), so \(p\) splits completely in \(E\) and in \(H\). As a class \(c\) varies, its \(\gamma_c\) has positive valuation at precisely one of the \(h\) primes of \(H\) above \(p\), and valuation there exactly \(v_p(2^n+1)\): the relative orbit product groups the distinct supports of the \(\beta_j\), and the valuation is unchanged under the unramified extension \(E/H\).

Since \(n\) is even, \(2^n+1\) lies strictly between the squares \((2^{n/2})^2\) and \((2^{n/2}+1)^2\). Choose an odd prime \(q\) of odd valuation. At the \(h\) distinct primes of \(H\) above \(q\), the valuation-parity vectors of the \(\gamma_c\) are the \(h\) unit coordinate vectors. Their squareclasses therefore have exact dimension \(h\) in \(H^\times/H^{\times2}\). In particular the class of \(D_n\), which equals the product of these classes, is nonsquare in \(H\). Adjoining \(\sqrt{D_n}\) kills exactly the one-dimensional span of that class, so the \(\gamma_c\) have span of dimension \(h-1\) in \(K^\times/K^{\times2}\).

At every odd place of \(K\), each \(\gamma_c\) has even valuation. Indeed at any odd \(p\) in the row, when the original valuation is odd, the primes of \(H\) at \(p\) have valuation 1 on the rational squarefree integer \(D_n\), so adjoining its square root has ramification index 2. When the original valuation is even it is already suitable, and additional ramification does not change that parity. Odd primes outside the row are units for every \(\gamma_c\). Thus square roots of \(\gamma_c\) give unramified or trivial extensions at odd places (after removing a square of a uniformizer, the residue-unit square-root polynomial has separable reduction).

At the dyadic places, congruence \(\gamma_c=1+4u\) with integral \(u\) suffices in any number field, regardless of dyadic ramification. Indeed \(y=(\sqrt{\gamma_c}-1)/2\) solves \(y^2+y=u\), a monic polynomial with separable reduction in characteristic 2. It gives an unramified extension or splits. If \(H\) is real, the relative norm defining \(\gamma_c\) pairs complex conjugates in every embedding because complex conjugation fixes \(H\); each pair is strictly positive. In the rational exceptional case \(2^b=2\), the factor itself is \(1+B>0\). Thus all \(\gamma_c\) are totally positive for real \(H\), and \(K\) is real, so all its real places also split. For CM \(H\), there are no real places. These observations prove that \(K(\sqrt{\gamma_c}:c)\) is everywhere unramified; the exact degree and (1) follow from Kummer theory and the Hilbert class field.

## 2. Actual separate layers and norm descent to different subfields

Write \(n=2^s u\), \(s\ge1\), \(u\) odd, and \(E=\mathbf Q(\zeta_n)\). For each \(d\mid u\) put
\[
 E_d=\mathbf Q(\zeta_{2^s d}),\qquad
 M_d=\Phi_{2^{s+1}d}(2)=\Phi_{2^s d}(4),\qquad
 \beta_{d,j}=1-4\zeta_{2^s d}^{j}\quad((j,2^s d)=1).
\]
Then \(\prod_d M_d=2^n+1\) and within each layer \(\prod_j\beta_{d,j}=M_d\). The equality of the cyclotomic values follows by pairing opposite primitive \(2^{s+1}d\)-th roots (valid because \(s\ge1\)). In particular, all paired radicands are 1 modulo 4.

Let \(H\subseteq E\) be arbitrary, \(h=[H:\mathbf Q]\), and put \(H_d=H\cap E_d\), \(h_d=[H_d:\mathbf Q]\). For a set of retained layers \(\mathcal A\subseteq\{d:d\mid u\}\), assume only
\[
 \gcd(M_d,n)=1\quad(d\in\mathcal A).\tag{2}
\]
Define \(\gamma_{d,c}=N_{E_d/H_d}(\beta_{d,j})\) for each of the \(h_d\) distinct relative-orbit labels, and view them as elements of \(H\). Then their global squareclasses are independent in \(H\); write
\[
 R(H,\mathcal A)=\sum_{d\in\mathcal A}h_d.
\]
For \(K=H(\sqrt{D_n})\), \([K:\mathbf Q]=2h\), and
\[
 \boxed{\operatorname{2\!-rank}\mathrm{Cl}(K)\ge R(H,\mathcal A)-1.}\tag{3}
\]
If any layer is omitted, the \(-1\) can be removed provided the omitted layer has an odd-valuation primitive prime unramified in \(H\) and absent from all retained layer values, dividing the full row to odd valuation. In particular, when \(\gcd(n,2^n+1)=1\), one may retain all layers to obtain
\[
 \boxed{\operatorname{2\!-rank}\mathrm{Cl}(H(\sqrt{D_n}))\ge
 \sum_{d\mid u}[H\cap\mathbf Q(\zeta_{2^s d}):\mathbf Q]-1.}\tag{4}
\]
For this all-layer bank, the contributed unramified rank is exactly the right-hand side. This is a lower bound for the class rank, not a claim that all of the class group is generated by these radicands.

### Proof

A rational prime \(p\) dividing a retained \(M_d\) is odd and prime to \(n\), by (2). Since the roots of \(\Phi_{2^sd}\) stay distinct at every prime of \(E_d\) above \(p\), exactly one \(\beta_{d,j}\) vanishes at each such place and its valuation equals \(v_p(M_d)\). The cyclotomic order is \(\operatorname{ord}_p(4)=2^s d\), hence \(\operatorname{ord}_p(2)=2^{s+1}d\), because \(s\ge1\). This also shows \(p\) splits completely in \(E_d\). Such a prime cannot occur in another layer \(M_{d'}\): since \(p\nmid n\), the same root-order argument there would require \(d'=d\). In \(H_d\), the support of each relative-norm \(\gamma_{d,c}\) is one prime above \(p\), with valuation \(v_p(M_d)\), and the \(h_d\) relative-orbit labels have distinct supports; this is the same distinct-root and unramified-valuation argument as Sec. 1. Upon passing from \(H_d\) to \(H\), these support sets remain nonempty and pairwise disjoint, with valuations unchanged because \(H/\mathbf Q\) is unramified outside primes dividing \(n\).

[Granville, Theorem 1](https://arxiv.org/abs/1212.6306) supplies a prime \(q_d\) with exact base-two order \(2^{s+1}d>2\), dividing \(2^{2^{s+1}d}-1\) to odd valuation, since the exceptional index 6 is not divisible by 4. It divides \(M_d\) to that odd valuation (the primitive order makes all other cyclotomic factors units). For a retained layer, (2) ensures \(q_d\nmid n\). The parity vectors of its \(h_d\) labels therefore have nonempty disjoint supports at primes of \(H\) above \(q_d\), whereas all other retained layers are units there. As the \(q_d\) are distinct for different orders, this proves independence of all \(R(H,\mathcal A)\) classes. Independently, the primitive odd prime for the *top* order \(2n\) exceeds \(2n\), so is unramified in \(H\) and appears to odd valuation in the full row; hence \(D_n\) is not a square in \(H\). Adjoining its square root kills at most one dimension of the retained span. In the all-layer case, the product of all labels is \(2^n+1\), so exactly one dimension is killed. In the omitted-layer situation spelled out after (3), parity at that unused prime proves \(D_n\) is not in the retained span, so no dimension is killed.

At every odd prime dividing a retained \(M_d\), the parity of the valuation in the full row is precisely its parity in this one layer. The above unramified descent and passage to \(H(\sqrt{D_n})\) therefore make all retained radicand valuations even, by the exact same local argument as Sec. 1. All other odd primes are units for these radicands. The congruence \(1\bmod4\) descends through the relative norm and remains true upon embedding into \(H\), so each radical extension is unramified at the dyadic places as before. When \(H\) is real, each \(H_d\) is real and conjugates occur in positive pairs in the norm (for \(2^s d=2\), the factor is 5). Thus the ordinary Hilbert class field contains the constructed elementary unramified extension. Kummer ranks now prove (3) and (4).

## 3. Explicit infinite ordinary 2-class-field towers, including fixed degree

The [Hajir–Maire form of Golod–Shafarevich](https://doi.org/10.1023/A:1017537415688), Theorem 3 with empty ramification set, guarantees an infinite ordinary Hilbert 2-class-field tower for a number field of signature \((r_1,r_2)\) if its 2-class rank exceeds \(2+2\sqrt{r_1+r_2+1}\). For \(K=H(\sqrt{D_n})\), this threshold is \(2+2\sqrt{h+1}\) for CM \(H\), or \(2+2\sqrt{2h+1}\) for real \(H\).

- **All rows in fixed high dyadic colors, degree 32.** In Sec. 1 take fixed \(H=\mathbf Q(\zeta_{32})\), \(h=16\), for every \(n\) divisible by 32. Then the resulting CM degree-32 field has rank at least 15, exceeding its threshold. In the real case take \(H=\mathbf Q(\zeta_{64})^+\), \(h=16\), for every \(n\) divisible by 64. The resulting totally real degree-32 field has rank at least 15, greater than \(2+2\sqrt{33}\). In particular these families include every pure Fermat seed \(2^{2^s}+1\) for \(s\ge5\) or \(s\ge6\), respectively. The positive nonsquare parity kernels of pure Fermat seeds are pairwise coprime, so give infinitely many distinct rational squareclasses. Each is odd with a prime divisor unramified in the fixed dyadic field \(H\); different kernels have distinct classes in \(H^\times/H^{\times2}\), as shown by valuation at a prime dividing one but not the other. Thus these examples give infinitely many distinct quadratic twists of the *same* degree-16 fields.
- **General prime-rank rows, degree 8 CM and degree 16 real.** Fix \(s\ge1\) and an odd prime \(r\) not dividing the seed \(2^{2^s}+1\). Put \(n=2^s r\). Fermat's little theorem gives \(2^n+1\equiv2^{2^s}+1\bmod r\), so \(\gcd(n,2^n+1)=1\) and both layers \(d=1,r\) qualify. For \(s\ge3\), choose fixed \(H=\mathbf Q(\zeta_8)\), \(h=4\), which lies in both layer fields; (4) gives rank at least 7, greater than \(2+2\sqrt5\). For \(s\ge5\), take fixed totally real \(H=\mathbf Q(\zeta_{32})^+\), \(h=8\), yielding rank at least 15, greater than \(2+2\sqrt{17}\). These give infinite ordinary 2-towers for every such prime row, in degree 8 or 16 respectively, and the families contain infinitely many distinct fields. For distinct odd primes \(r,r'\), their top-layer values are coprime: every prime divisor is unramified and of order \(2^{s+1}r\) or \(2^{s+1}r'\), which cannot coincide. Granville's odd-valuation primitive prime of the top layer occurs in its row kernel but not in other such kernels or the seed. At primes of the fixed \(H\) above that rational prime the distinct squareclasses are detected by odd valuation, proving distinctness.
- **Composite exponent rows.** If \(u\) is a product of odd primes each having odd base-two order (for example primes \(7\bmod8\)), no prime of \(u\) divides the plus row, so all layers qualify. For fixed \(H\subseteq\mathbf Q(\zeta_{2^s})\), (4) gives rank at least \(h\tau(u)-1\). In particular for \(s\ge2\), \(H=\mathbf Q(i)\) and \(u\) the product of two distinct primes \(7\bmod8\), the CM degree-4 field has rank at least 7, exceeding \(2+2\sqrt3\). For \(s\ge4\), \(H=\mathbf Q(\zeta_{16})^+\), \(h=4\), the same \(u\) gives real degree-8 fields of rank at least 15, exceeding \(2+2\sqrt9\). Infinitely many distinct fields follow by fixing one prime of \(u\) and varying the other over primes \(7\bmod8\), since primitive odd-valuation top-layer primes have different orders and all non-top orders divide the indicated exponent. The use of many ramified primes to produce large class ranks is classical; these bounds identify an explicit normed unramified bank of the claimed size, without a class-number computation.

These are actual algebraic consequences for parity kernels of fixed shifted powers, not small root-discriminant records. The earlier odd-row construction applies by a different dyadic local argument and the earlier full quadratic norm-twisted banks retain larger cyclotomic fields. The fixed low-degree and general norm descent above are the point of this note. General existence of infinite Hilbert class-field towers and explicit cyclotomic tower constructions are classical; see also I. E. Shparlinski, *Infinite Hilbert class field towers over cyclotomic fields*, Glasgow Math. J. 50 (2008), 27–32, doi:10.1017/S0017089507003977.

## 4. Limitation for actual square owners

The square roots in the unramified bank deliberately remove *odd* valuations by the parity-kernel extension. An actual native owner at even depth already contributes an even valuation before adjoining \(\sqrt{D_n}\); it satisfies all local unramifiedness checks with no additional condition. At an odd-depth owner the kernel twist ramifies and doubles the valuations. An even-depth prime's ideal contribution is a square in the principal-ideal relations among the radicands; its Artin symbol raised to that even exponent is trivial in the elementary quadratic bank. Thus the construction is compatible with arbitrarily many even-depth owners, including isolated Wieferich prime squares, and neither the class rank nor the infinite Hilbert tower implies a squarefree row. The exact target of Erdős #1102 remains open.
