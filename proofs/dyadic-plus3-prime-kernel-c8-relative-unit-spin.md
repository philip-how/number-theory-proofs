# Exact cyclic-eight lift and quartic relative-unit spin in the prime-kernel even +3 sector

AI-assisted unconditional structural result, 29 December 2026. Internally independently checked. No priority claim. This follows the exact [D4 quartic setup](dyadic-plus3-d4-dyadic-unit-primitivity.md) and [real torus](dyadic-plus3-primitive-unit-saturated-torus-coset.md). It gives an independent relative-unit square-spin calculation at actual erased primes, but all resulting square-power tests align with existing parity, so no generic isolated-owner exclusion.

## 1. Actual fields and norm units

Let n=2m with m>=3, X=2^m, X²+3=q z² with q prime squarefree kernel and z>0. Then q≡19 mod24. Set s=√−3, E=Q(s), J=Q√(3q), F=Q√−q, B=EJ=EF. Let ζ²=1+X/s and ζ'²=1−X/s, K=Eζ, K'=Eζ', L=E(ζ,ζ'). By the linked D4 proof, L/F cyclic4, totally tamely ramified at the unique inert prime over3, unramified elsewhere, split at2. Over E the group is C2², with reflection ρ fixing K and flipping K', τ²ρ fixing K', and τ a generator of Gal(L/F) interchanging E-conjugate quartics. The only quadratic subfields of L/Q are E,J,F, so i is not in L.

There exists θ∈O_J of norm −3: one can use the norm−3 conclusion of the real torus note directly if its exponent k is even. In fact existence holds for prime q without that hypothesis. Classical [narrow genus theory](https://www.rnta.eu/4MSRNTA/PROC4MSRNTA.pdf#page=27) for J of discriminant 3q=(-3)(-q) gives narrow 2-rank one. The finite-unramified quadratic genus extension J√−3 is complex at both real places (at 3,q unramification follows from the two relatively prime discriminant factors). Its narrow character is nontrivial on a mixed-sign principal ideal by real local reciprocity, so the ordinary class group is odd. Here norm−1 is impossible modulo ramified3. The sole ramified prime over3, of order at most2, is therefore principal. Positive norm3 is impossible: if a²−3qb²=12, then a divisible3 and the equation divided by3 gives −q b²=1 modulo3, impossible q≡1 mod3. This proves norm−3 existence. The argument below needs just that existence; in the k-even branch it is already known independently.

Normalize θ by sign to have residue 1 modulo4 at both split dyadic places of J; the two unit residues agree modulo4 since their product −3=1 mod4. Write θ=v+w√(3q): its trace is 2 modulo4, so the two half-integral numerator coefficients are even. Then v=3r (integer r), q w²=3r²+1. Dyadic congruences imply v odd and w even; modulo8 then w=2 mod4. Because θ=1 mod4 at both branches, v+w=1 mod4, giving r=1 mod4. Also gcd(r,w)=1. For any odd l|r, q w²=1 mod l, so (q/l)=1. Signed quadratic reciprocity with q≡3 mod4 and r=1 mod4 gives (r/q)=1. In particular (v/q)=(3/q)=−1. Since v²≡−3≡X² mod q and (X/q)=(-1)^m, one obtains
\[
               v\equiv X\pmod q\quad(m\text{ odd}),\qquad
               v\equiv-X\pmod q\quad(m\text{ even}).       \tag{1}
\]

Let R=√θ, R'=s/R, so R'²=bar θ. The field L'=J(R,R') is D4, cyclic4 over F: its generator sends R→R', R'→−R, hence conjugates θ and s. At3, J/Q ramified, B/J unramified (F inert at3); θ odd valuation1 persists, giving L'/B tame ram2 and L'/F tame inertia4. At2 the normalized rational dyadic θ units are 1 or5 modulo8, hence squares in unramified E_2; both dyadic primes split completely. Elsewhere θ is a unit and B/F unramified, giving unramified quadratic L'/B. Thus L'/F has exactly conductor(3), and the odd class number of prime-discriminant imaginary F implies its ray group at(3) has unique C4 quotient. Hence L'=L. Choose τ to be the generator with τR=R', τR'=−R. This choice interchanges K,K' (their respective quadratic characters over E). As (R+R')²=2(v+s), (1) shows that E(R+R') is K for m odd and K' for m even: they are the only two E-quadratic subfields of L having ramification at exactly one oriented q-prime, with selected orientation s=−X. Indeed at q the norm of 2(v+s) is 12q w², of odd q exponent, and the other factor is unit there.

Set
\[
                      u=-\theta/s\in O_B^\times.
\]
This is a unit since θ and s have the same valuations at the ramified prime above3 and are units elsewhere (the prime above3 of J stays unramified/inert in B). Norm_B/F(u)=−1 and τu=−u^{-1}, ρu=u^{-1}. The [cyclic ambiguity formula](https://arxiv.org/abs/1309.1071) for L/F gives |Cl(L)^Gal(L/F)|=h(F)/[U_F:U_F∩Norm L^×], since only3 ramifies totally and F has no real places. The denominator divides2; h(F) odd implies the quotient odd and index1. Thus h(L) odd: a nontrivial finite 2-group acted on by C4 would have nontrivial fixed points by its orbit-counting identity.

The unit u is a local norm from L/B everywhere. At the sole ramified place3, its residue is −w√(−q) (since θ/s reduces w√(−q)); norm of that residue F9/F3 equals w²q=1 modulo3 from q w²=3r²+1. Thus it is a square in F9, the tame quadratic unit norm test. Elsewhere u is a unit in unramified or split local extensions, and there are only complex places. By the [Hasse norm theorem](https://gdz.sub.uni-goettingen.de/download/pdf/PPN252457811_1931/PPN252457811_1931.pdf#page=69) there is γ0∈L^× with N_L/B γ0=u. Its ideal has norm1; hence (γ0)=I/τ²I for a fractional ideal I (opposite valuations at split primes, zero elsewhere). Since h(L) is odd, I^h principal generated by λ, where h=h(L). Then ν=γ0^h τ²λ/λ is a global unit with norm u^h, and γ=ν/u^((h−1)/2) is a global unit with
\[
                             N_{L/B}\gamma=u.              \tag{2}
\]

## 2. Explicit cyclic-eight lift and relative unit parity

Put v0=γ τγ, and Δ=R/(u v0). These are global elements, v0 unit. Under τ, R→s/R, τu=−1/u, and v0/τv0=γ/(τ²γ)=γ²/u by (2). Therefore
\[
                 \tau\Delta/\Delta=\gamma^2,qquad
                    N_{L/F}\gamma=-1.                       \tag{3}
\]
In particular Δ is not a square in L: if Δ=t², then τt/t=±γ and taking norm to F gives 1=−1. The lift τ√Δ=γ√Δ has fourth power changing its sign, so M=L(√Δ)/F is cyclic8. It ramifies totally at3 with tame inertia8: R has valuation1 in L at3 (θ has valuation2 there) and u,v0 units. Elsewhere odd primes unramified because Δ unit, and at2 L/F splits and Δ unit, so discriminant of local quadratic generator divides4. Thus conductor M/F divides (3)·(4), with full inertia8 at3. In particular no cyclic16 extension of F can contain M regardless of other finite ramification: inertia of an abelian 2-extension at the inert prime3 is tame cyclic of order at most |F9^×|=8, and an inertia subgroup of order≤8 in C16 has image of order≤4 in C8, contradicting full inertia8 of M/F.

Let e be generator modulo torsion of the norm-one relative units of K/E, normalized e=1 at its unique prime over3. Such normalization uses −1; K/E norm-one torsion is ±1 since its roots of unity equal μ6 of E and relative norm squares torsion (from the linked D4 proof). The unit group has rank1. Put e'=τe, similarly normalized in K'. The units γργ and γ/(ργ u) belong respectively to K and K' and have relative norm1: the first is fixed ρ, norm to E by τ² equals uρu=1; the second is inverted under both ρ and τ², hence fixed τ²ρ and norm1. Therefore for integers i,j and signs σ1,σ2,
\[
            \gamma\rho\gamma=\sigma_1 e^i,
          \qquad \frac{\gamma}{\rho\gamma\,u}=\sigma_2 e'^j.
\]
At the ramified prime3 of L the residue field is F9, τ inertia, ρ acts as x→x³ (nontrivial on inert F residue). If γ mod3=g, Norm_L/F γ gives g⁴=−1, and u mod3=g². Both displayed left sides reduce to −1 (respectively g⁴ and g/(g³g²)=g^-4), so σ1=σ2=−1 by normalization of e,e'. Multiplying recovers
\[
                 \gamma^2=u e^i e'^j,\qquad
                 v_0^2=-e^{i-j}e'^{i+j}.                    \tag{4}
\]
Here τu=−u^-1 and τe'=e^-1. If i+j even then both exponents of latter formula even, giving square root of −1 in L, impossible. Thus i+j odd.

At selected q-place of E (s=−X) in L/E, K ramifies, K' unramified quadratic since (2/q)=−1, so ρ and τ² act on residue as Frobenius of F_{q²}/F_q. The residue of γργ is therefore u; from (1), u=−θ/s=(-1)^{m+1} there since θ reduces v. Hence e^i=(-1)^m in F_q; e itself has residue ±1 because norm1 at ramified selected q in K. At conjugate q-place, τ²ρ fixes K' ramified branch and acts as residue Frobenius, so γ τ²ργ=−e'^j (by (2) and second equation with σ2=−1) reduces conjugate u'=−u=(-1)^m. Hence e'^j=(-1)^{m+1}. If m odd this forces i odd, e selected q residue−1; if m even it forces j odd, e' conjugate q residue−1. By transport e' at conjugate q matches e at selected q. Since i+j odd, in all cases
\[
                   i\equiv m\pmod2,\qquad j\equiv m+1\pmod2,
                  \qquad e\equiv-1\text{ at selected q}.    \tag{5}
\]

## 3. Exact spin at erased prime owners

Take any erased p>3, p|z, p∤q (no assumption on e_p or owner height), select orientation of E by s=−X modulo p. Let χ2=(2/p), λ=(-1/p), and χJ=(3q/p). At selected p, ζ has positive valuation and its square radicand after removing even depth has square sign χJ χ2, while the conjugate radicand reduces2 with sign χ2, by known D4 actual Frobenius calculation. Thus if χJ=1 both quartic branches locally split over E for χ2=1 and both inert for χ2=−1; if χJ=−1 precisely one splits: K' when χ2=1, K when χ2=−1. In all cases the maximal needed residue field over E is F_{p²}. For a local relative unit of K use its quadratic residue character in F_p^× if split, and its square character in norm-one torus G=ker N(F_{p²}^×→F_p^×) if inert. Denote these signs of normalized e at selected and conjugate E primes E_sel,E_conj. In a split branch the two lifts give inverses by norm1 and hence same sign, so well-defined.

For χJ=1, θ square sign at either split J place is χ2 by D4 (L'=L above; L/B quadratic), and u at selected branch reduces θ/X hence rational Legendre χ2^{m+1}; at conjugate branch u=−θ/X hence sign λχ2^{m+1}. If χ2=1 use ordinary Legendre in (4) to get sign relation E_sel^i E_conj^j = χ2^{m+1} at selected prime, and swapped equation at conjugate with λ factor. If χ2=−1, both quartics inert. Put t=v_2(p−1) and use character Ψ(a)=a^((p²−1)/2^(t+1)) on F_{p²}^× (identify ±1 signs on norm-one subgroup). On G this is exactly its square sign, because the exponent is odd times (p+1)/2. At either prime Norm γ=u (τ² is local Frobenius), both e,e' in G. For rational u the quotient Ψ(γ²)/Ψ(u) is its Legendre symbol: exponent of u in ratio is (p−1)/2^t times [1−(p+1)/2], an odd multiple of (p−1)/2. Thus same character equations. Using (5) gives in all split-J cases
\[
 (E_{sel},E_{conj})=
 \begin{cases}
             (1,\lambda),&m\text{ odd},\\
             (\lambda\chi_2,\chi_2),&m\text{ even}.
 \end{cases}                                                  \tag{6}
\]

For χJ=−1, p is inert in F and L/F splits at p (known D4). At selected E prime Frobenius φ fixes K' if χ2=1 (φ=τ²ρ), and fixes K if χ2=−1 (φ=ρ). The cyclic8 M/F just constructed has Frobenius at the F rational ideal (p) equal to the central sign λ: since p≡1mod3 always for even actual n, its residue at3 is1, at4 ±1, and local −1 at4 is identified with −1 at3 by global units. At3 full inertia8 sends local −1 to the unique order2 element. Thus in L residue Fp² the Legendre sign of Δ is λ.

The exact map φR=δ R' has sign δ=(-1)^m χ2: the E-quadratic radical (R+R')² has sign of selected ζ² for m odd and conjugate ζ'² for m even, by (1). This is a Galois automorphism statement, not a division by R+R' in residue (which may vanish). Hence Norm_Fp²/Fp R=δ s=δ(−X), giving quadratic character (−1/p)^(m+b2+1) χ2^m where b2=0 or1 with χ2=(-1)^b2. The unit u=−θ/s has norm1 (φu=u^-1) and is square in Fp², since entire norm-one subgroup lies in squares. From Δ=R/(u v0),
\[
                         (v_0/F_{p²})=\lambda^{m+b_2}\chi_2^m.
\]
If φ=τ²ρ, Norm_Fp²/Fp γ=−e'^j and Norm τγ=−e'^i, by the defining unit norm relations and τ^-1φτ=ρ. If φ=ρ, Norm γ=−e^i and Norm τγ=−e^{-j}; inverse exponent does not affect quadratic sign. As i+j odd, the Legendre character of the rational branch relative unit equals the above character of v0.

To also evaluate the norm-one character of the inert branch, note first its u sign. At selected p already u=θ/X. Choose y²=X in Fp², so Norm y=χ2^m X. Then Norm(R/y)=δ(−X)/(χ2^m X)=(-1)^{m+b2+1+b2m}. As u=(R/y)² has norm1, its square sign in G is exactly that norm ±1 (the only two square roots differ by −1 of norm1). Write this sign ω; for χ2=+ it is (-1)^{m+1}, and for χ2=− it is +. Use Ψ above on the two relations (4): γ²=u e^i e'^j and (τγ)²=−u^-1 e'^i e^-j. Here Ψ(-1)=(-1)^((p+1)/2)=−λ. If one branch unit h is rational and the other H is norm-one, the extra minus sign in Normγ or Normτγ gives ratio Ψ(γ²)/Ψ(h^k)=−χ_p(h)^k (also for negative exponents), by the same rational exponent identity as in the split-J case. Thus for φ fixing K' (χ2=+) the equations are
\[
 \omega E_{sel}^{,i}=-E_{conj}^{,j},\qquad
 (-\lambda)\omega E_{sel}^{,j}=-E_{conj}^{,i}.
\]
We used inverse signs equal signs. For φ fixing K (χ2=−), interchange which e is rational to obtain
\[
 \omega E_{conj}^{,j}=-E_{sel}^{,i},\qquad
 (-\lambda)\omega E_{conj}^{,i}=-E_{sel}^{,j}.
\]
Together with rational branch sign and (5), this gives the exact inert-J table:
\[
\begin{array}{c|c|c}
 &m\ \mathrm{odd}&m\ \mathrm{even} \\ \hline
 \chi_2=+1 &(-1,\lambda)&(-\lambda,1)\\
 \chi_2=-1 &(-1,\lambda)&(\lambda,-1)
\end{array}                                                   \tag{7}
\]
Each entry lists (E_sel,E_conj), with the split branch quadratic sign and inert branch norm-one sign understood as above.

## 4. Scope of the spin evaluation; no owner contradiction

The actual norm-one dyadic S-unit h0=(1+ζ)/(1−ζ) of K/E has anti-valuation a0=m−2, is primitive modulo torsion (linked prior D4 note), and gives −h0=ξ^k e^j0 with gcd(k,j0)=1 after ξ normalized at3. If k even, m is even. At selected p ζ≡0 so −h0≡−1; its square sign is λ for split branch and −λ for inert branch. At conjugate p ζ²≡2, one has −h0=(1+ζ)^2; square sign + for split branch, − for inert branch since its two square roots have relative norm−1 in the inert case. These are exactly the m-even column in (6) and (7) for e. Thus the square condition that primitivity would impose when k is even is automatic: the explicit cyclic8 lift does not exclude p. When m odd k is odd, no 2-primary obstruction via this exponent.

The independent D4 result also gives the 4-power barrier in the real J-torus when m odd: set u0=θ/X in that norm-one torus. For split J its square character is χ2/χ2^m=1. For inert J its square-root R/y has norm (-1)^{m+b2+1+b2m}=1 for m odd, hence u0 square there too. Thus θ/barθ=u0² is a fourth power at all such erased p (for split case order where fourth and square coincide is automatic as well). This agrees with all prior saturated real-torus sign constraints if k divisible4. Higher 8-power tests in J require genuinely new information and are not obtained from the now-maximal cyclic lift M/F.

No statement here proves that any erased p cannot occur. In particular the odd degree owner count, ordinary/native first-hit phase and fixed-shift squarefree-infinitude questions remain open. The full calculation is an explicit relation between actual row orientation, relative fundamental unit residue, and class-field lifting, not a sufficient local-to-global criterion.
