# Exact twisted and untwisted norm indices at every native prime-power rank

AI-assisted partial research note, 27 December 2026; internally checked, not externally refereed. This generalizes the [prime-rank norm detector](fermat-recursive-kummer-norm-detector.md) to every native prime-power rank and replaces its local-r reciprocity calculation by an explicit integral local norm. It does not resolve fixed-shift squarefree infinitude. Standard class-field and homology inputs are as in the preceding note (Tate's knot theorem, cyclic Hasse norm theorem, and arithmetic local/global Artin reciprocity).

## Setup and results

Let P be a positive power of 2 (including 1), B=2^P, C=2P, F=B+1, and r>F an odd prime. Fix integers j>=1 and s>=j, and put K_j=Q(zeta_{r^j}), compatible with K_s. Define h=v_r(2^(r-1)-1), and

M_j=(B^(r^j)+1)/(B^(r^(j-1))+1)=prod_i p_i^(e_i),
alpha_j=B+zeta_{r^j}, beta_j=alpha_j/zeta_{r^j}=1+B/zeta_{r^j}.

Every p_i is native: ord_{p_i}2=C r^j, p_i=1+C r^j t_i, and r does not divide p_i. Indeed M_j is the cyclotomic factor Phi_{r^j}(-B), r does not divide it since B+1<r, and a prime distinct from r dividing it has ord(-B)=r^j. Since r is odd, ord(B)=2r^j; P is dyadic, so ord(2)=2P r^j. Write nu_i=v_r(t_i), and define

d_j=min_i(j+nu_i+v_r(e_i)), H=h+j-1.

This definition deliberately allows r to divide e_i. By LTE v_r(M_j-1)=H: putting Y=B^(r^(j-1)),
M_j=1+(Y/(Y+1))(Y^(r-1)-1), with Y mod r=B and
v_r(Y^(r-1)-1)=h+j-1.
Also LTE gives each p_i^(e_i)≡1 mod r^(j+nu_i+v_r(e_i)), so d_j<=H.

Choose bP≡-1 mod r^j, and for any s>=j set T_{s,j}=K_s((2 zeta_{r^j}^b)^(1/r^s)). Let H_2=max(h,j), and write lambda_T=min(j,max(0,s+j-H_2)). For A>=1 and w=v_r(A), the exact global norm criteria in T_{s,j}/K_j are:

beta_j^A iff w>=max(0,s-d_j);
zeta_{r^j}^A iff w>=lambda_T;
alpha_j^A iff w>=max(0,s-d_j,lambda_T).

In addition, for E_{s,a}=K_s(2^(1/r^a)), 1<=a<=s, let S=max(s,a+j), lambda_E=max(0,j-max(0,H_2-a))=min(j,max(0,a+j-H_2)). The exact global norm criteria in E_{s,a}/K_j are:

beta_j^A iff w>=max(0,S-d_j);
zeta_{r^j}^A iff w>=lambda_E;
alpha_j^A iff w>=max(0,S-d_j,lambda_E).

These are equivalently exact powers of r annihilating the respective classes in the global norm quotient. For j=1 and e_i prime to r this recovers both previous diagonal and off-diagonal results. The group Hasse norm principle need not hold for E, but the specific actual elements have the displayed norms.

## Twisted diagonal Hasse norm principle

Put x=2 zeta_{r^j}^b. At any prime2 of K_s, v(x)=1, so X^(r^s)-x is Eisenstein. Its root gamma gives degree r^s over K_s. Because x belongs to K_j, the automorphism of K_s/K_j acting by t=1+r^j extends fixing gamma, by the root power basis. Thus T/K_j is Galois with split group A_0 semidirect B_0, A_0=Z/r^s, B_0=C_{r^(s-j)}, action t. For s=j it is cyclic; otherwise H_2 of this finite group (integral homology) vanishes. In total degree two of the split homology LHS spectral sequence the only candidate is H_1(B_0,A_0)=A_0^(B_0)/N A_0, zero because invariants are r^(s-j)A_0 and LTE gives v_r(N)=s-j for N=1+t+...+t^(r^(s-j)-1). Tate's knot theorem gives Hasse norm principle. This extension is unramified outside 2,r by its cyclotomic and radical descriptions.

## Exact local norms at all primes other than r

Norm_{K_j/Q}(alpha_j)=M_j. Every p_i splits completely in K_j since p_i≡1 mod r^j; its unique selected prime dividing alpha_j is given by zeta_{r^j}=-B in the residue field and has valuation e_i. Beta has the same ideal. In every residue field over K_s of such a selected prime,
x^C=2^C zeta_{r^j}^(bC)=zeta_{r^j}^(2+bC)=1
since B²=zeta_{r^j}² and bP≡-1 mod r^j. Because r does not divide C, x has order prime to r, and hence is an r^s-th power in that residue field. The extension T/K_s splits there by Hensel. Its total residue degree over K_j is therefore r^max(0,s-j-nu_i), the cyclotomic degree. A local unramified norm beta_j^A or alpha_j^A is possible exactly when this degree divides A e_i. Over all selected native primes this is precisely w>=max(0,s-d_j). The other primes outside 2,r impose no condition on these elements (unramified units).

At a prime2 of K_j the residue field cardinality is 2^(ord_{r^j} 2), whose multiplicative group has r-valuation H_2=max(h,j) by LTE. The ramification degree of T/K_j there is r^s, since K_s/K_j is unramified and radical inertia total. Beta_j is congruent to 1 in its residue field and is a local norm, since the local degree is odd and its principal units admit roots of that degree by Hensel. For torsion zeta_{r^j}^A and alpha_j^A the residue torsion order is r^max(0,j-w). Residue norms on units consist exactly of r^s-th powers (finite-field norm surjective, then raise to ramification degree), so the local criterion is w>=max(0,j-max(0,H_2-s))=lambda_T. Principal-unit factors cause no additional obstruction.

## Explicit local norm at r, all regimes simultaneously

We work with local completions denoted by the same K notation. Let
m=min(s,h-1), ell=j+m, k=s-m, L=max(s,ell).
There is u in Q_r with u^(r^m)=2, by the Teichmüller decomposition and logarithm. Choose the local radical generator gamma satisfying
gamma^(r^k)=u zeta_{r^ell}^b.
It indeed has gamma^(r^s)=2 zeta_{r^j}^b; our global radical root can be embedded this way at the place r, and other choices give conjugate local extensions. Since b is prime to r, the relation shows that the local field T contains K_ell, and hence K_L.

If k=0, then gamma=u zeta_{r^ell}^b lies in K_ell and T=K_L. If k>0, then m=h-1 and v_r(u^(r-1)-1)=1. The element u zeta_{r^ell}^b is not an rth power in K_L: otherwise u would be an rth power in K_{L+1}, since zeta_{r^ell} has an rth root there. To exclude the latter, remove the Teichmüller factor of u (already an rth power in Q_r), leaving u_1 with v_r(u_1-1)=1. The polynomial (1+X)^r-u_1 is Eisenstein over Q_r, giving a root field of degree r that cannot be Galois, since it would then contain all conjugate roots and therefore zeta_r, whose degree r-1 does not divide r. But any subfield of the abelian cyclotomic K_{L+1}/Q_r is Galois. This contradiction proves the claim. As K_L contains the requisite roots of unity, prime-power Kummer degree gives [T:K_L]=r^k. This includes the case ell>s when additional cyclotomic roots actually occur in the local field.

Now compute the norm of the explicit local integer 1+gamma^P. Since r does not divide P and the radical degree r^k is odd,

N_{T/K_L}(1+gamma^P)=1+u^P zeta_{r^ell}^{bP}=beta_0 in K_ell.

The same formula holds when k=0 by identity. Next [K_ell:K_j]=r^m and the cyclotomic conjugates of zeta_{r^ell}^{bP} range through its product with all r^m-th roots of unity. Their product identity with the plus sign (odd degree) gives

N_{K_ell/K_j} beta_0=1+u^(P r^m) zeta_{r^j}^{bP}=beta_j.

Consequently
N_{T/K_j}(1+gamma^P)=beta_j^(r^(L-ell)).
Since L-ell=max(0,s-j-min(s,h-1))=max(0,s-H), and d_j<=H, the required native threshold w>=max(0,s-d_j) ensures beta_j^A is a local norm. No local character calculation needed.

For torsion, Norm_{T/K_j}(zeta_{r^L})=zeta_{r^j}^{r^k} by the relative radical degree and cyclotomic norm. If h>s then k=0, so every torsion power is a local norm. If h<=s then H_2<=s (recall s>=j), so lambda_T=j and the allowed torsion powers are all 1. In either case the dyadic torsion criterion suffices here. Thus the local norm conditions for beta and torsion established above are globally sufficient by the Hasse norm principle of T/K_j. The exact alpha criterion follows by multiplication for sufficiency and the independent native/dyadic conditions for necessity.

## Untwisted E_{s,a}: beta and native valuation

At selected native p_i, its residue cardinality over K_s has r-valuation max(s,j+nu_i). The residue class of 2 has order of r-valuation j. In a cyclic finite field group containing mu_{r^a}, adjoining an r^a-th root of an element of order r-valuation j yields unramified radical residue degree r^max(0,a+j-max(s,j+nu_i)): the Frobenius on a radical root multiplies it by 2^((q-1)/r^a), where q is the residue cardinality. (All roots are units and the prime is away from 2,r.) Thus the total residue degree over K_j is

r^[max(0,s-j-nu_i)+max(0,a+j-max(s,j+nu_i))]
 = r^max(0,S-j-nu_i), S=max(s,a+j).

Local valuations force w>=max(0,S-d_j) for beta and alpha. This lower bound for beta is sufficient globally: the twisted diagonal T_{S,j} contains E_{s,a}, since taking the r^(S-a)-th power of its radical generator yields 2^(1/r^a) times zeta_{r^(j+a)}^b (up to a root of unity already in K_S), and S>=s and S>=j+a. Thus the exact twisted beta norm criterion at level S and transitivity produce the claimed norm in E.

## Untwisted E_{s,a}: torsion

At a prime2 the ramification degree in E/K_j is r^a, so the same residue argument gives the necessary lambda_E. We prove this sufficient.

Write xi=zeta_{r^s}, so N_{K_s/K_j}xi=zeta_{r^j}; E/K_s is cyclic degree r^a. If a>=h, either h>j, in which case H_2=h<=a and lambda_E=j, or h<=j, in which case lambda_E=min(j,a). When lambda_E=j the allowed torsion powers are 1. In the remaining case w>=a; then xi^A is a local norm everywhere in E/K_s simply because its local Artin symbols have exponent dividing r^a. Cyclic Hasse norm, followed by norm down, gives the result.

Suppose a<h. The radical splits at r since 2 is an r^a-th power in Q_r; xi^A is a unit and has zero relative local Artin symbols away from primes2 (all other places unramified). Let sigma generate Gal(K_s/K_j), action t=1+r^j on roots of unity and the additive relative radical group A_0=Z/r^a, lifting it to E while fixing the radical. (If s=j the group is trivial; take the orbit computation below with q=1 and t formally 1+r^j acting modulo r^a, which equals 1 because a<=s=j.) Let c_P denote the additive local symbol of xi^A at a prime P of K_s. At primes2, with residue cardinality Q=2^ord_{r^s}(2), tame reciprocity yields c_P= -A(Q-1)/r^s in Z/r^a relative to the generator zeta_{r^a}; in particular v_r(c_P)>=w+max(h,s)-s. This sign uses arithmetic uniformizer Frobenius; only the valuation is needed. The local symbols are constant per sigma-orbit: by naturality c_{sigma P}(xi^A)=t c_P(sigma^-1 xi^A)=c_P(xi^A), since sigma acts on xi by t.

At2 the sigma-orbit length is q=r^max(0,min(s,h)-j), by the cyclotomic residue degrees. If h>=j then the assumption w>=lambda_E=max(0,a+j-h) (a<h) gives v_r(c_P)+v_r(q)>=a. If h<j then lambda_E=a (a<h<j), so c_P=0 mod r^a. In either case c_P's valuation plus that of q is at least a. On an orbit with common symbol c, choose x_0=0 and x_i=c(t^i-1)/(t-1) mod r^a; the recurrence x_i-t x_{i-1}=c closes around the orbit because N=1+t+...+t^(q-1) has valuation v_r(q) by LTE and cN=0. Its orbit sum is c(N-q)/(t-1)=0 mod r^a: binomial expansion N-q=sum_{i=2}^q binom(q,i) r^(j(i-1)) gives valuation >=v_r(q)+j for odd r, using v_r binom(q,i)>=v_r(q)-v_r(i). For q=1 the symbol c must already be zero and choose x=0.

Set x_P=0 at all remaining places. This finite local symbol vector sums to zero. Cyclic global class field theory gives a principal v in K_s^× with these prescribed relative symbols: lift the vector to an idele, whose global Artin is zero; the idele Artin kernel is K_s^× times the relative idele norm image, so remove the norm factor. Then xi^A sigma(v)/v has relative local symbol c_P+t x_{sigma^-1 P}-x_P=0 everywhere. By cyclic Hasse norm it is the norm of an element of E. Its norm down to K_j is zeta_{r^j}^A by telescoping. This proves sufficiency of lambda_E. When s=j one can simply note all c_P=0 by the same valuation and orbit q=1, no nontrivial sigma needed.

Finally alpha_j^A=beta_j^A zeta_{r^j}^A; the two already proved sufficient criteria combine, and independent native/dyadic constraints force both. All displayed exact norm indices follow.

## Scope

Even for j=1 with a singleton e_i=2, the invariant d_j uses the r-adic valuation of e_i, not whether e_i is 1 or 2. The theorem therefore does not exclude isolated native square owners. It completes the arithmetic norm detector for every primitive r-power rank, including the possible r-divisible exponents at higher ranks; no general HNP claim for untwisted E is made. The explicit local norm at r also replaces the preceding more delicate character cancellation when j=1.


## Addendum: exact indices at mixed odd native ranks with a fixed prime-to-r part

The same proof works for a substantially larger set of genuine native factors, not just pure prime-power ranks. Fix an odd integer m_0≥1, a dyadic positive integer P, B=2^P, and C=2P. Let r>max(m_0,B+1) be an odd prime with r not dividing Φ_{m_0}(−B)Φ'_{m_0}(−B). For fixed m_0 and B this excludes only finitely many primes: the first polynomial value is nonzero, and the derivative is nonzero at the real point −B<−1 because the real logarithmic derivative is a sum of strictly negative terms (x−Re ω)/|x−ω|² over the roots on the unit circle. Use Φ_1(X)=X−1.

For j≥1, let m=m_0 r^j, K_j=Q(ζ_m), K_s=Q(ζ_{m_0 r^s}) for s≥j, and
```
M=Φ_m(−B)=∏ p_i^{e_i}
α=B+ζ_m, β=1+B/ζ_m.
```
Every p_i is native, with ord_{p_i}(2)=Cm, hence p_i=1+Cm t_i. Put h=v_r(2^(r−1)−1), d=min_i(j+v_r(t_i)+v_r(e_i)), H=h+j−1, H_2=max(h,j). Choose bP≡−1 mod m. For the extensions
```
T_{s,j}=K_s((2ζ_m^b)^(1/r^s)),
E_{s,a}=K_s(2^(1/r^a)), 1≤a≤s,
```
the **entire displayed table of exact norm criteria above holds verbatim**, on replacing α_j, β_j, ζ_{r^j}, d_j there by α, β, ζ_m, d, respectively. Thus the thresholds for β^A are max(0,s−d) in the twisted field and max(0,max(s,a+j)−d) in the untwisted field, for w=v_r(A). The torsion thresholds are respectively min(j,max(0,s+j−H_2)) and min(j,max(0,a+j−H_2)); the threshold for α^A is the maximum of the corresponding two. No restriction on the e_i being prime to r is needed.

**Native support and exact leading digit.** Write X=(−B)^(r^{j−1}), H=h+j−1. The cyclotomic identity M=Φ_{m_0}(X^r)/Φ_{m_0}(X) follows from r not dividing m_0. We have X≡−B mod r and v_r(X^r−X)=H by LTE. Taylor expansion at X, using the nonvanishing hypotheses on the value and derivative, gives v_r(M−1)=H exactly. In particular r does not divide M. If a prime q dividing m_0 also divided M, reduction of Φ_{q^u n} modulo q (where q does not divide n) gives the power Φ_n^φ(q^u); thus −B would have order m/q^u modulo q, divisible by r^j>q−1, impossible. A prime dividing B cannot divide M because m>1 has cyclotomic constant term one. For p dividing M, now p does not divide mB, the usual exact cyclotomic order gives ord_p(−B)=m. As m is odd and P dyadic this implies ord_p(2)=Cm. Applying LTE to the factors p_i^{e_i} shows d≤H. Also Norm_{K_j/Q}(α)=M, and the unique selected prime over each p_i has residue ζ_m=−B and valuation e_i, as before.

**Transfer of the global proof.** The degree, split semidirect group, and vanishing H_2 for T_{s,j}/K_j are independent of m_0: the cyclotomic automorphism fixing the prime-to-r part and acting on the r-part by 1+r^j still lifts fixing the radical generator. At the selected native primes x=2ζ_m^b satisfies x^C=1 in the residue field, hence the radical splits there; the cyclotomic residue degrees and the untwisted radical Frobenius degrees are exactly those already calculated. All nonnative places outside 2 and r, including primes dividing m_0, are relatively unramified (the radical is a unit with separable reduction and the r-power cyclotomic extension is unramified there); α,β are units. At 2 the residue fields have cardinalities 2^ord_{m_0 r^s}(2). Since r>m_0, the order modulo m_0 is prime to r (take it to be 1 if m_0=1), so v_r(2^ord_{m_0 r^s}(2)−1)=max(h,s). Thus all dyadic residue norm and orbit computations remain identical. The torsion factor of order prime to r is always a global norm from an extension of r-power degree: take a suitable power in the base. It suffices to treat its r-primary part ζ_{r^j}.

**Explicit local norm at r.** In the completions write ζ_m=η ξ_j, where η has order m_0 and ξ_j is a primitive r^j-th root, with compatible lifts. The cyclotomic completions contain the same fixed unramified extension generated by η, and a totally ramified cyclotomic r-part. Set m'=min(s,h−1), ell=j+m', k=s−m', L=max(s,ell), and take u^(r^{m'})=2 in Q_r. An r^{m'}-th root η_0 of η of order m_0 exists in the base. Choose the local radical γ so that
```
γ^(r^k)=u η_0^b ξ_ell^b.
```
The local field contains K_L (recover ξ_ell^b from this relation). When k>0 the radicand is not an r-th power there: otherwise, removing the prime-to-r unit root and lifting the cyclotomic factor to K_{L+1} would make u an r-th power in an abelian extension of Q_r, impossible by the same shifted Eisenstein argument. Thus the local radical degree is r^k; when k=0 the field is K_L. The explicit product norm is
```
N_{T/K_L}(1+γ^P)=1+u^P η_0^{bP} ξ_ell^{bP},
N_{K_ell/K_j}(1+u^P η_0^{bP} ξ_ell^{bP})
=1+B η^{bP} ξ_j^{bP}=β.
```
Consequently N_{T/K_j}(1+γ^P)=β^(r^(L−ell)), with L−ell=max(0,s−H)≤max(0,s−d). The torsion computation at r is unchanged for the r-primary roots, since the unramified factor is fixed. Thus the complete twisted norm theorem follows by the same Hasse norm principle.

Finally T_{max(s,a+j),j} contains E_{s,a}: its radical generator raised to r^(max(s,a+j)−a) differs from 2^(1/r^a) by a root of unity in the larger cyclotomic field (the prime-to-r root is already in K_j). Norm transitivity yields the exact native lower bound for β in E. The relative cyclic torsion-symbol correction for ξ_j is unchanged as the prime-2 orbit lengths, action, local residue valuations, and global Artin kernel proof are identical. This finishes the table.

This adds mixed odd ranks for each fixed m_0 and all sufficiently large primes r, but still measures the r-adic depth of each exponent; it cannot by itself distinguish an exponent one from an exponent two at an isolated native square owner.
