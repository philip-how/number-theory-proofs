# Full dyadic Kummer rank and exact odd inertia in genuine plus-one layers

*AI-assisted proof note, 23 December 2026. This passes from the [single-radical composition order](cyclotomic-composition-tower-exact-global-index.md) and [primitive odd-valuation layer count](dyadic-primitive-rank-parity-kernels.md) to full joint radical fields of the actual layers, including their Galois closure, nonabelian degree and odd local inertia. The odd-valuation existence input is Granville's theorem. These fields detect valuation depth by local ramification but do not contradict the existence of unrestricted square owners.*

Let \(n=2^s u\), \(u\) odd and \(s\ge0\). The actual cyclotomic layers of \(2^n+1\) are
\[
 2^n+1=\prod_{d\mid u}\Phi_{2^{s+1}d}(2).
\]
Put
\[
 {\cal D}=\{2^{s+1}d:d\mid u\}\setminus\{6\},\qquad
 {\cal D}_>=\{D\in{\cal D}:D\ge\sqrt{2n}\}.
\]
The missing layer 6 is the Bang-Zsigmondy exception. Define
\[
 M=\sum_{D\in{\cal D}}\varphi(D)
        =n-2\boldsymbol1_{s=0,\ 3\mid u},\quad
 M_>=\sum_{D\in{\cal D}_>}\varphi(D),\quad t_>=|{\cal D}_>|.
\]
Then \(M_>\ge M-\tau(u)\sqrt{2n}=n-O(n^{1/2+o(1)})\), uniformly as \(n\to\infty\): every omitted rank is \(<\sqrt{2n}\) and contributes at most its rank, and \(\tau(u)=n^{o(1)}\). In particular the top layers carry almost all of the total conjugate count, not merely many distinct ordinary primes.

For \(e\ge1\) set
\[
 k_e=\mathbb Q(\zeta_{\operatorname{lcm}(2n,\,2^e)}),\qquad
 R_e=\mathbb Z/2^e\mathbb Z,\qquad
 \alpha_{D,a}=2-\zeta_D^a\quad(a\in(\mathbb Z/D\mathbb Z)^\times).
\]
For \({\cal E}\subseteq{\cal D}\) let
\[
 L_{{\cal E},e}=k_e\big(\alpha_{D,a}^{\,1/2^e}:D\in{\cal E},\
                          a\in(\mathbb Z/D\mathbb Z)^\times\big).
\]
All these fields are finite Galois over \(\mathbb Q\) (they contain the base roots of unity and every conjugate of each radical). We use \(L_e=L_{{\cal D},e}\), \(L_{>,e}=L_{{\cal D}_>,e}\).

## 1. Exact top-layer degree and Galois group

The top layers satisfy
\[
 \boxed{
 [L_{>,e}:k_e]=2^{eM_>},\qquad
 \operatorname{Gal}(L_{>,e}/\mathbb Q)
 \simeq R_e^{M_>}\rtimes\operatorname{Gal}(k_e/\mathbb Q).
 }                                                               \tag{1}
\]
The action on the \(D\)-block sends the basis element indexed by \(a\) to \(\chi_e(\sigma)\) times the one indexed by \(\sigma a\), where \(\chi_e\) is the cyclotomic character on \(\mu_{2^e}\) and \(\sigma a\) is multiplication of \(a\) by the restriction of \(\sigma\) modulo \(D\). The finite-level maximal abelian component over the cyclotomic base is exactly
\[
 [L_{>,e}\cap\mathbb Q^{\rm ab}:k_e]
                    =2^{\min(e,s+1)t_>}.
\]
Equivalently
\[
 \boxed{[L_{>,e}\mathbb Q^{\rm ab}:\mathbb Q^{\rm ab}]
             =2^{eM_>-\min(e,s+1)t_>}.}                         \tag{2}
\]
Thus even after absorbing all abelian extensions of \(\mathbb Q\), the depth-\(e\) joint field of top layers has exponential degree in \(en\).

For proof use [Granville, Theorem 1](https://arxiv.org/pdf/1212.6306), Primitive prime factors in second-order linear recurrence sequences, Acta Arithmetica 155 (2012), 431–452. Its base-2 specialization explicitly states that for every \(D>1\) other than 6, there exists a primitive prime \(q_D\) dividing \(2^D-1\) to an odd power. Thus \(\operatorname{ord}_{q_D}(2)=D\), \(q_D>D\), and \(h_D=v_{q_D}(\Phi_D(2))\) is odd. The chosen primes for distinct ranks are necessarily distinct. For \(D\in{\cal D}_>\), we have \(q_D D>2n\) and \(\gcd(q_D,D)=1\), while \(D\mid2n\). Consequently \(q_D\nmid2n\). This odd prime is unramified in \(k_e\).

In \(\mathbb Q(\zeta_D)\), \(q_D\) splits completely, and for each \(a\) there is exactly one place where \(\zeta_D^a\equiv2\pmod{q_D}\). The valuation of \(\alpha_{D,a}\) at this place is \(h_D\) and the other conjugate \(\alpha_{D,b}\) are units there: reduction of the \(D\)-th roots is separable and the norm of \(2-\zeta_D\) is \(\Phi_D(2)\). Extend this oriented place to \(k_e\); since the extension is unramified at \(q_D\), that valuation is unchanged. No other rank \(D'\in{\cal D}\) has \(\alpha_{D',b}\) divisible there, since \(q_D\nmid D'\) and \(2\) modulo \(q_D\) has exact order \(D\). Thus every coordinate in the top bank has a private valuation \(h_D\) invertible modulo \(2^e\). A relation in \(k_e^\times/k_e^{\times 2^e}\) forces every exponent to be zero modulo \(2^e\). Kummer theory gives the full relative degree and the relative group \(R_e^{M_>}\).

The full degree means that the algebra over \(k_e\) presented by the individual equations \(X_{D,a}^{2^e}=\alpha_{D,a}\) is already a field isomorphic to \(L_{>,e}\): the quotient has dimension \(2^{eM_>}\), and its natural surjective map to the radical field has the same dimension. For each \(\sigma\in\operatorname{Gal}(k_e/\mathbb Q)\), apply \(\sigma\) to base coefficients and permute the formal radicals \(X_{D,a}\mapsto X_{D,\sigma a}\). This respects the equations and composition, giving a genuine complement in the full Galois group. Conjugation on the Kummer coordinate automorphisms gives the stated twisted permutation action, proving (1).

Since the quotient \(G_e=\operatorname{Gal}(k_e/\mathbb Q)\) is abelian, the commutator subgroup of the semidirect product is precisely the subgroup generated by \((\sigma-1)R_e^{M_>}\), and its abelianization is the direct product of \(G_e\) with the relative coinvariants. For each block the action on the labels is transitive, so its coinvariants are cyclic, generated by the class of one coordinate. More explicitly fixing \(a_0=1\), any \(\sigma\) carrying \(a_0\) to \(a\) gives the relation \([e_a]=\chi_e(\sigma)^{-1}[e_{a_0}]\). The only relations on \([e_{a_0}]\) arise from the stabilizer of \(a_0\), since choosing coset representatives gives a well-defined inverse map from the quotient by those stabilizer relations. The stabilizer consists of automorphisms trivial modulo \(D\), whose cyclotomic character image modulo \(2^e\) is exactly the group of odd units congruent to 1 modulo \(2^{\min(e,s+1)}\). This uses the Chinese remainder theorem for the odd and dyadic parts of the common conductor, and \(v_2(D)=s+1\) for every block. The subgroup of scalar differences they generate in \(R_e\) is \(2^{s+1}R_e\), interpreted as zero when \(e\le s+1\). The coinvariant of each block is therefore cyclic of order \(2^{\min(e,s+1)}\), independently across blocks. In a finite Galois extension of \(\mathbb Q\), the fixed field of the commutator subgroup is exactly its intersection with \(\mathbb Q^{\rm ab}\); this yields (2).

## 2. All-layer degree at large radical depth

Every retained layer, not merely a top layer, contributes its full dimension in the inverse-limit rank. More precisely choose \(q_D,h_D\) as above for all \(D\in{\cal D}\) and put
\[
 \nu_D=
  \begin{cases}
    v_2(q_D-1),&q_D\mid2n,\\
    0,&q_D\nmid2n .
  \end{cases}
 \qquad B_n=\sum_{D\in{\cal D}}\nu_D\varphi(D).
\]
Then
\[
 \boxed{
 2^{eM-\sum_{D\in{\cal D}}\min(e,\nu_D)\varphi(D)}
                \le[L_e:k_e]\le 2^{eM}.}                      \tag{3}
\]
In particular \(B_n\ll\tau(u)\sqrt{2n}\log(2n)\) and is independent of \(e\). Indeed only \(q_D\mid2n\) contribute, and such a rank obeys \(D<\sqrt{2n}\) because \(q_D>D,\ \gcd(q_D,D)=1,\ q_D D\mid2n\). Also \(\nu_D\le\log_2(2n)\) in that case.

The proof of (3) is a triangular valuation argument. For any odd prime \(q\), an occurrence \(q\mid\Phi_{D'}(2)\) means either \(D'=\operatorname{ord}_q 2\) (primitive), or \(D'=\operatorname{ord}_q 2\cdot q^j\) for \(j\ge1\) (intrinsic). In the latter case \(v_q(\Phi_{D'}(2))=1\). These facts follow directly from LTE in the factorization \(2^{D'}-1=\prod_{t\mid D'}\Phi_t(2)\): with \(d=\operatorname{ord}_q2\), if \(d\mid D'\) the total valuation is \(v_q(2^d-1)+v_q(D'/d)\), and otherwise zero. Möbius subtraction gives exactly the initial valuation at \(d\) and one at each \(dq^j\). In particular at \(q_D\), only its block \(D\) and possible higher intrinsic ranks can have nonzero valuations.

At an oriented place of the primitive \(D\)-block, the valuation of \(\alpha_{D,a}\) in \(k_e\) is \(h_D e_{k_e}(q_D)\); the base \(\mathbb Q(\zeta_D)\) was unramified at \(q_D\) while \(k_e\) has absolute ramification index \(e_{k_e}(q_D)=\varphi(q_D^{v_{q_D}(2n)})\) (equal to one at exponent zero). The \(2\)-valuation of that coefficient is exactly \(\nu_D\), since \(h_D\) is odd. Every other orientation in its own block has valuation zero.

A relation modulo \(2^e\)-th powers among the \(M\) radicals has a vector of exponents in \(R_e^M\). Process the blocks in decreasing order of \(D\). Conditional on all already-processed higher-block exponents, choose for each \(a\) an extension to \(k_e\) of its oriented \(q_D\)-place. The corresponding necessary valuation equation has only that one unknown in the \(D\)-block, with coefficient of \(2\)-valuation \(\nu_D\); no lower block contributes. It therefore has at most \(2^{\min(e,\nu_D)}\) solutions for that exponent. Multiplying these upper bounds for the number of possible vectors over all coordinates gives at most \(2^{\sum\min(e,\nu_D)\varphi(D)}\) relations. Kummer theory proves (3). No independence of the unit classes is needed for this lower bound.

## 3. Exact infinite rank, also after abelian base change

Fix \(n\) and let \(k_\infty=\bigcup_e k_e\), \(L_\infty=\bigcup_e L_e\) with compatible radical choices. They are nested. The relative group
\[
                A_\infty=\operatorname{Gal}(L_\infty/k_\infty)
\]
embeds as a closed subgroup of \(\mathbb Z_2^M\) via compatible Kummer coordinates. The same valuation bound used in (3) works over \(k_\infty\): a relation modulo \(2^e\)-th powers over this field is already true over some \(k_{e'}\), and further dyadic cyclotomic steps are unramified at the odd primes \(q_D\), keeping all coefficients and the same triangular bounds. Hence the projection of \(A_\infty\) modulo \(2^e\) has index at most \(2^{B_n}\) in \(R_e^M\) for every \(e\). Consequently \(A_\infty\) has finite index at most \(2^{B_n}\) in \(\mathbb Z_2^M\) and is a free \(\mathbb Z_2\)-module of **exact rank \(M\)**. This includes the lower layers even when their primitive odd witnesses ramify in the common cyclotomic base.

The rank remains exactly \(M\) over \(\mathbb Q^{\rm ab}\). In fact choose an element of \(\operatorname{Gal}(k_\infty/\mathbb Q)\) fixing \(\zeta_{2n}\) and acting on all dyadic roots of unity by the scalar \(1+2^{s+1}\in\mathbb Z_2^\times\). Such an element exists by the Chinese remainder theorem on the fixed odd conductor \(u\) and the dyadic tower. Any lift to \(\operatorname{Gal}(L_\infty/\mathbb Q)\) conjugates \(A_\infty\) by that scalar, because it fixes every radicand \(\alpha_{D,a}\) and the Kummer pairing values transform cyclotomically. Thus the closed commutator subgroup contains \(2^{s+1}A_\infty\). The group of \(L_\infty\mathbb Q^{\rm ab}/\mathbb Q^{\rm ab}\) identifies with a subgroup of \(A_\infty\) containing these commutators (every finite abelian field is fixed by every commutator). This is a finite-index subgroup, hence also of exact rank \(M\). This conclusion requires no split semidirect-product assertion for the full lower-layer bank.

## 4. Exact odd-prime inertia and actual owner depth

Regardless of the finite degree bound (3), local tame Kummer theory gives the exact odd ramification at every level. For the full bank \(L_e/k_e\), fix a prime of \(k_e\) above an odd rational prime \(q\), and let \(a_{D,a}\) be the normalized local valuation of each \(\alpha_{D,a}\). With \(v_2(0)=+\infty\), its relative inertia order is
\[
             E_e(q)=2^{e-\min(e,\min_{D,a}v_2(a_{D,a}))}.      \tag{4}
\]
Indeed pass to the maximal unramified extension of the base completion: every unit there is a \(2^e\)-th power by residue-field algebraic closure and Hensel, since \(q\ne2\). The radical extension over that unramified field is generated by the corresponding powers of a uniformizer, with degree the order of the subgroup of \(\mathbb Z/2^e\mathbb Z\) generated by the valuations. This is exactly the ramified index of the original local extension. Formula (4) also applies to any selected subset of the bank using just its valuations. Galois conjugacy makes the result independent of the chosen prime.

These valuation numbers are explicit. If \(q\) has primitive rank \(D_0=\operatorname{ord}_q(2)\) in \({\cal D}\), the nonzero oriented value in that block (when present) is \(e_{k_e}(q)h_0\) with \(h_0=v_q(\Phi_{D_0}(2))\), as before. For the intrinsic block \(D_0 q^j\in{\cal D}\) the nonzero valuation in the original \(\mathbb Q(\zeta_{D_0q^j})\) is exactly one. To check this, its norm \(\Phi_{D_0q^j}(2)\) has \(q\)-valuation one by LTE; since the norm valuation is \(\sum_{\mathfrak q\mid q} f_\mathfrak q v_\mathfrak q(2-\zeta_{D_0q^j})\), the positive terms consist of a unique value one with residue degree one. At any chosen prime of the field \(k_e\) over \(q\), some conjugate radicand supplies that same oriented prime by the transitive Galois action. The intrinsic value in \(k_e\) is therefore multiplied by the relative ramification index, giving
\[
                    e_{k_e}(q)/\varphi(q^j).
\]
All remaining blocks have zero valuations. Thus (4) is a completely specified valuation formula in terms of actual primitive depths and intrinsic layers; at a prime dividing a conductor the ramification multiplier is retained.

For any odd \(q\nmid n\) dividing the actual row \(2^n+1\), \(D_0\) lies in \({\cal D}\) and \(q\nmid2n\); it is primitive in that layer (no intrinsic layers with this prime are present), and its depth in the layer equals the whole-row depth \(h=v_q(2^n+1)\) by LTE. Only its oriented coordinate contributes, so
\[
                   \boxed{ E_e(q)=2^{e-\min(e,v_2(h))}.}       \tag{5}
\]
In particular every actual top-layer owner satisfies this formula even with just the top bank, since being primitive in a top rank implies \(q>D_0\ge\sqrt{2n}\) and \(q\nmid2n\). A valuation-two owner has relative inertia exactly \(2^{e-1}\) for every \(e\ge1\), versus \(2^e\) at depth one. Odd depths greater than one also give full \(2^e\), so this distinguishes the exact \(2\)-adic valuation of the depth, not necessarily depth one from every repeated depth.

For \(q\mid n\) dividing the whole row, let \(j=v_q(n)\ge1\). Its largest intrinsic layer \(D_0q^j\) divides \(2n\) and has the same dyadic color. Except for the case \(D_0q^j=6\), it belongs to \({\cal D}\) and supplies valuation \(e_{k_e}(q)/\varphi(q^j)=1\), forcing \(E_e(q)=2^e\) for the full bank. The exceptional case is exactly \(q=3,n\) odd, \(v_3(n)=1\). Here the only layers containing \(3\) are ranks 2 and 6, and 6 was omitted. Its valuation in rank 2 is one and the common base multiplier is \(\varphi(3)=2\), giving \(E_e(3)=2^{\max(0,e-1)}\). At every odd \(q\nmid2^n+1\) all the radicands are units locally, and the relative extension is unramified.

In particular the odd prime contribution of the full field discriminant can be expressed exactly as a root-discriminant identity. If \({\rm rd}_{\rm odd}(F)\) denotes the odd-prime factor of \(|{\rm disc}(F)|^{1/[F:\mathbb Q]}\), then
\[
 \log{\rm rd}_{\rm odd}(L_e)-\log{\rm rd}_{\rm odd}(k_e)
   =\sum_{\substack{q\mid 2^n+1\\q\ {\rm odd}}}
          \frac{1-1/E_e(q)}{e_{k_e}(q)}\log q.                \tag{6}
\]
At \(q\) the relative different is tame, giving relative discriminant exponent \([L_e:k_e](1-1/E_e(q))\) at each prime of \(k_e\) over \(q\). The sum of their residue degrees divided by \([k_e:\mathbb Q]\) is \(1/e_{k_e}(q)\), giving (6). The wild contribution at 2 is not evaluated here.

The all-layer rank and exact top-layer degree above hold for every fixed row without a hypothesis on whether it is squarefree. In particular a genuine isolated square owner of even primitive depth reduces its tame inertia at corresponding levels, but the enormous Kummer field still exists thanks to the separate primitive odd-depth witness in its rank. No incompatibility of these local data or of the field degrees is established, and there is no exclusion of isolated square divisors or conclusion of fixed-shift squarefree infinitude.