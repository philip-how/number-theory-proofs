# Exact p-split kernel of the expanded actual-owner Kummer bank

*AI-assisted scoped consequence of [the actual-owner p-primary Kummer theorem](fermat-actual-owner-p-primary-kummer-conductors.md), 23 December 2026. This separates the huge nonrational Kummer rank from the directions split at every orientation of the defining owner. It does not exclude arbitrary isolated square divisors.*

Let \(p\) be an actual odd primitive plus-one owner of even rank \(D=\operatorname{ord}_p(2)>2\), with \(h=v_p(\Phi_D(2))\) (so \(h\ge2\) when it is a square owner). As in the earlier theorem \(1\le h<p\). Put
\[
 K_e=\mathbb Q(\zeta_D,\mu_{p^e}),\qquad m=\varphi(D),\qquad
 \alpha_a=2-\zeta_D^a,\quad a\in(\mathbb Z/D\mathbb Z)^\times ,
\]
and let \(S\) be the set of rational prime divisors of \(\Phi_D(2)\), with \(h_q=v_q(\Phi_D(2))\) for \(q\in S\). In particular \(p\in S,\ h_p=h\), and
\[
                  \prod_a\alpha_a=\prod_{q\in S}q^{h_q}.     \tag{1}
\]
Define the expanded radical field
\[
 M_e=K_e\big(\alpha_a^{1/p^e},q^{1/p^e}:a\in
                  (\mathbb Z/D\mathbb Z)^\times,\ q\in S\big).
\]
Write \(R=\mathbb Z/p^e\mathbb Z\).

**Theorem.** The exact relative Kummer degree, both over \(K_e\) and even over \(\mathbb Q^{\rm ab}\), is
\[
 \boxed{
 [M_e:K_e]=[M_e\mathbb Q^{\rm ab}:\mathbb Q^{\rm ab}]
                                =p^{e(m+|S|-1)}.}            \tag{2}
\]
The only relation between the displayed radical classes is the norm relation (1), with arbitrary coefficient in \(R\). All these degrees are exact, including when the cofactor primes themselves have large valuation.

Let \(M_e^{\mathrm{spl}}\) be the largest intermediate extension of \(M_e/K_e\) in which **every prime of \(K_e\) over \(p\)** splits completely. Set \(S'=S\setminus\{p\}\) and \(\lambda_q=\log_p(q)/p\) for \(q\in S'\), with the usual logarithm on rational \(p\)-adic units. Then
\[
 \boxed{
 M_e^{\mathrm{spl}}=K_e\left(
         \big(\prod_{q\in S'}q^{v_q}\big)^{1/p^e}:
       (v_q)\in R^{S'},\ \sum_{q\in S'}\lambda_q v_q=0\bmod p^e
                       \right).}                            \tag{3}
\]
In particular this all-orientation split field contains no extra nonrational conjugate direction: such coordinates can be eliminated collectively by the exact norm relation, not by assuming each oriented local unit separately vanishes. If \(S'\ne\varnothing\), set \(b'=\min_{q\in S'}v_p(\lambda_q)\); its relative Galois group is abstractly
\[
             (C_{p^e})^{|S'|-1}\oplus C_{p^{\min(e,b')}}.     \tag{4}
\]
If \(S'=\varnothing\), (3) is just \(K_e\). The same split radical lattice applies after any cyclotomic enlargement of the base \(K_e\) (the local radical-power test stays the rational one by odd-\(p\) descent). No such assertion is made for an arbitrary extension abelian merely relative to \(K_e\), which could already contain some of the radical fields.

## Proof

Recall the rational abelian root descent lemma from the earlier note: for \(F=\mathbb Q\) or \(\mathbb Q_p\), if \(E/F\) is an abelian extension containing \(\mu_{p^e}\), then \(E^{\times p^e}\cap F^\times=F^{\times p^e}\). Its elementary proof uses maximal root extraction, adjusts by roots of unity and reduces to a non-\(p\)-th power with irreducible degree-\(p\) binomial, whose root field could not be Galois since it would have to contain \(\zeta_p\) of degree \(p-1\). This applies even to an infinite algebraic abelian extension, since each proposed root lies in a finite subextension.

Consider a product represented by exponents \(x_a,y_q\in R\),
\[
                     A=\prod_a\alpha_a^{x_a}\prod_{q\in S}q^{y_q}.
\]
At a chosen place of \(K_D=\mathbb Q(\zeta_D)\) over \(p\), the completion is \(\mathbb Q_p\), since the actual order \(D\mid p-1\). Among all orientations of \(\zeta_D^a\), precisely one satisfies \(\zeta_D^a\equiv2\bmod p\); its associated \(\alpha_a\) has valuation \(h\), while every other \(\alpha\) and every rational \(q\ne p\) is a unit. Every such orientation occurs at a place of \(K_D\) over \(p\), and extends to \(K_e\). In the \(\mathbb Q_p\) normalization prior to cyclotomic ramification, the valuation of \(A\) there is therefore \(hx_a+y_p\).

If \(A\) becomes a \(p^e\)-th power in \(\mathbb Q^{\rm ab}\), use each oriented \(p\)-embedding and the local abelian root lemma: its valuation \(hx_a+y_p\) must vanish modulo \(p^e\) at every orientation. Since \(h<p\), it is invertible in \(R\), so all the \(x_a\) have one common value \(x=-y_p/h\) in \(R\). Using (1), its radical class reduces to the rational class
\[
 \prod_{q\in S}q^{y_q+xh_q}
           =\prod_{q\in S'}q^{y_q+xh_q}
                     \quad\bmod\text{ rational }p^e\text{-th powers}.  \tag{5}
\]
By the global abelian root lemma this rational class can be a \(p^e\)-th power in \(\mathbb Q^{\rm ab}\) only if it already is a rational \(p^e\)-th power. Unique factorization therefore requires \(y_q+xh_q=0\) in \(R\) for all \(q\in S'\), and the \(p\)-coordinate was already zero. Conversely these are exactly the multiples of the norm relation (1), which holds in \(K_e\) itself. The kernel of the class map is thus \(R\) times the one vector \((1,\ldots,1,-h_q:q\in S)\), which has order \(p^e\) because the conjugate coordinates equal 1. Kummer duality proves (2), with precisely that relation. No claim of a chosen splitting of generators beyond this presentation is needed.

For (3), the relative radical group is the quotient by that norm relation, which we have just determined. By Kummer theory the largest subextension in which a prescribed collection of places all split corresponds to the subgroup of global radical classes that become \(p^e\)-th powers at every one of the prescribed locally completed bases. To check this, each radical's local extension is trivial if and only if its class is a local \(p^e\)-th power, and the full split subfield is the compositum of all such cyclic quotient fields (equivalently the annihilator of the subgroup generated by the local decomposition groups). At every \(p\)-place the original radicands lie in the embedded \(\mathbb Q_p^\times\) because \(K_D\) splits there, whereas the base completion of \(K_e\) is the cyclotomic field \(\mathbb Q_p(\mu_{p^e})\). The local root lemma thus gives exactly the rational \(\mathbb Q_p\) power test, not a weaker test using the ramified normalized valuation of the larger base. It forces the same orientation equations and hence precisely the reduction (5). After reduction the class is rational, a unit at \(p\), and its local test is now independent of orientation. On units the decomposition into prime-to-\(p\) torsion and logarithms of principal units shows that it is a \(p^e\)-th power precisely when
\[
                         \sum_{q\in S'}(y_q+x h_q)\lambda_q
                                      \equiv0\bmod p^e.
\]
Every such reduced class occurs directly by taking all \(x_a=0,\ y_p=0\), and the remaining exponents arbitrary. The rational classes of distinct primes of \(S'\) are independent modulo \(p^e\)-th powers even after abelian enlargement by the global lemma. This proves exactly (3). The kernel of the one-row matrix \((\lambda_q)_{q\in S'}\) modulo \(p^e\) has structure (4) by elementary Smith operations over \(\mathbb Z_p\), and duality preserves those abstract cyclic orders.

Finally if \(K_e\) is enlarged by a cyclotomic field, the completions at \(p\) may become further ramified or unramified but are still abelian over \(\mathbb Q_p\). The same root lemma and same complete set of orientations therefore apply to the enlarged base, preserving both (2) and (3). This handles the increasing cyclotomic tower as well; no local unit test was relaxed by enlargement.

For an actual primitive depth-two owner \(p\), \(S'\ne\varnothing\): Granville's base-2 primitive odd-valuation theorem (Theorem 1 of [arXiv:1212.6306](https://arxiv.org/pdf/1212.6306)) supplies an odd-depth primitive prime at rank \(D\ne6\), which cannot equal the depth-two owner. (Rank 6 has no primitive owner.) If \(p\) is the sole repeated factor in the primitive layer, all primes of \(S'\) have valuation one. The split kernel then involves precisely their \(p\)-adic rational logs. For instance if there is only one other prime \(q\), the maximal split quotient is cyclic of order \(p^{\min(e,v_p(\log_pq/p))}\). These constraints hold pointwise at the actual owner, but the logarithms of the complementary primes are not controlled universally and no contradiction of isolated square ownership is obtained.

For a concrete check at the actual Wieferich parent \(p=1093\), \(D=364\), the integer
\[
 \Phi_{364}(2)=27874229774809882510340478978177992948105221
\]
has exact valuation 2 at \(1093\) and valuation 1 at the prime \(4733\), whose order of 2 is also 364. Both orders, valuations and primality of these two small primes follow by exact integer modular arithmetic or trial division. The Fermat quotient of 4733 at 1093 is 613 modulo 1093, i.e.
\[
          (4733^{1092}-1)/1093\equiv613\pmod{1093}.
\]
Consequently \(b'=0\) in (4) at this actual owner, regardless of the factorization of the remaining cofactor: its all-orientation split quotient has precisely \(|S'|-1\) full cyclic directions and no extra finite torsion direction. No primality claim about the remaining large cofactor is needed.