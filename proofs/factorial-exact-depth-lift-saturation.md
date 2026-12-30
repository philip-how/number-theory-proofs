# Exact-depth saturation and growing lifted-digit spreading at actual factorial owners

*AI-assisted proof note, 30 December 2026. No priority claim.* Companion to the elementary critical weighted-bank and annular harmonic saturation theorems. Conditional structural consequences at the critical bank size; the uniform unit-target lift bound itself is unconditional. No generic singleton or squarefree-infinitude claim.

## 1. Full annular saturation and exact depth

Fix exponent e≥2 and nonempty finite menu of K distinct signed nonzero squarefree shifts. Choose n0 sufficiently large that each actual prime-power owner p^e of n!+c, n≥n0, is physical p>n, and each p,n has at most one such label c. Let W be the union bank. For p large write u=log p, t=log u, w_p=t²/u, B(T)=Σ_{p∈W,0<t≤T} w_p. Assume all K shifts eventually non-e-free and critical finite C=limsup B(T)/T=Ke/(2−log3). The independently checked harmonic theorem implies B(T)/T→C.

For fixed 1<a<b<3 set
d_j(a,b)=((b−1)^2−(a−1)^2)/(2j).
Let H_{p,j}(a,b) be the harmonic mass Σ1/n of actual labelled depth≥j contacts of p in [u^a,u^b]. The local-window geometric integration of the elementary binomial-enhanced fibre gives
H_{p,j}(a,b) ≤ (d_j(a,b)+o(1)) w_p
for j=e,e+1, uniform as p→∞. For j=e, full dispersion is forced:

**For every δ>0, Σ_{p∈W,t≤T: H_{p,e}(a,b)<(d_e−δ)w_p} w_p=o(T).**

Proof: as in the audited annular sparsity theorem, integrate local-window harmonic capacity outside [u^a,u^b] to obtain ≤(2/e−d_e+o) w_p. A deficient prime then has full harmonic capacity ≤(2/e−δ+o)w_p. In the uniform truncated kernel F_x(t)=(min(x/t,3)−1)_+², x=log X, such a prime with t≤x/3 has allowance 2/e times w_p, so subtract δw_p. All error sums are o(x) since B(log U_X)=O(x) and per-prime relative errors tend0 uniformly in X, where U_X=(1/e)log(X!+max|c|). The union-bank harmonic total Kx+O(1) must then satisfy
Kx+O(1) ≤ (1/(2e))∫_0^x F_x(s)dB(s) − δΣ_{deficient p,t≤x/3} w_p +o(x).
The main integral/x has limsup ≤(2−log3)C/e=K, proving the assertion with x=3T. For δ≥d_e the deficient inequality is void, harmless. Thus both upper and lower annular limits relative to w_p are saturated in weighted measure.

In particular for every η>0, weighted almost all p (exceptions o(T) as above) satisfy
H_{p,e}(a,b)−H_{p,e+1}(a,b) ≥ (d_e−d_{e+1}−η)w_p.
These are *exact depth e contacts*, since one label per p,n, and depth≥e+1 subset of depth≥e. The coefficient d_e−d_{e+1}=((b−1)^2−(a−1)^2)/(2e(e+1)) is positive. Each n in annulus has 1/n≤u^(−a), so if η smaller than coefficient, weighted almost all primes have at least
(d_e−d_{e+1}−η) u^(a−1)(log u)^2
actual exact-depth-e contacts there. In particular, for each fixed epsilon>0 sufficiently small, take a=3−epsilon/2, b=3−epsilon/4 and conclude >u^(2−epsilon) exact-depth-e contacts for weighted almost every critical prime when u large. This replaces the earlier merely depth≥e abundance conclusion by actual nonzero next digits.

## 2. Uniform entropy bound for an arbitrary lifted unit target

Let p be prime, k≥1 any integer (may grow), q=p^k, A any unit residue modulo q. Consider physical factorial indices n<p in an interval [N,rN] with fixed r>1 and n!≡A modq. Write X=rN, U=k logp, G=U/log X, α=log U/log X. As X→∞ with α in any fixed compact subinterval [α0,α1] inside (0,1),
#contacts ≤ 1+[(r−1)(1−α)+o(1)] N log X/U,                        (1)
uniformly in p,k,A,N (r and compact range fixed).

This is exactly the earlier common-factorial-modulus proof with effective U in place of fixed e logp, and needs no bound on k separately or on the height of representative A. Details: adjacent selected physical contacts have gap h>G and P_h(n)≡1 modq, since the common target unit cancels. Partition h/G from1 to (1−ε)/(1−α) into boundedly many bands [r_j,r_{j+1}] with r_{j+1}−1<αr_j−κ for fixed uniform κ>0, possible by recurrence r_next=min(target,1+αr_lower−κ). For m=floor(r_jG), m!|P_h(n) and p>h≥m, hence signed (here positive) quotient (P_h(n)−1)/q in one fixed residue −q^{-1} mod m!. Its log is at most (r_{j+1}−1)U, below log m!=(αr_j+o(1))U uniformly. Therefore all products in one band equal exactly. Every gap starts at n≥N=X/r, and h between G and bounded multiple of G. The elementary binomial large-prime lemma (Legendre prime power in binomial ≤X; Chebyshev small prime count; log binom≥(1−α1+o)h logX) gives a prime ℓ≫G logG dividing this product. Disjoint gap intervals in [N,X] number at most X/ℓ=o(N/G) for that band. Long gaps total span ≤(r−1)N, each > (1−ε)G/(1−α), yielding count ≤(r−1)(1−α)N/((1−ε)G)+o(N/G)+1. Send ε→0 after X: (1). Uniformity is only in compact α, which also ensures G→∞ and N/G→∞ uniformly.

As a finite-window consequence take u=log p, N=u^β with fixed β>1, k=u^(γ+o(1)), 0≤γ<β−1. Any one lifted unit target mod p^k then has at most
[(r−1)(β−1−γ)+o(1)] N logu/(k u)
physical contacts in [N,rN], absorbing the 1 since k≤u^(β−1−margin) eventually. Thus any actual e-depth fibre with ≥θ N logu/u contacts in that window, fixed θ>0, must occupy at least
[θ/((r−1)(β−1−γ))+o(1)] k
distinct lifted unit residues modp^k, for k≥e. This does not assume critical global support. In a single fixed shift fibre the count equals the number of distinct next digits classes (n!+c)/p^e mod p^(k−e).

## 3. Lifted residue spreading in a saturated annulus

Fix 1<a<b<3 and fixed 0≤γ<a−1. Let k=k(p)≥e integer with k=u^(γ+o(1)) as u→∞; if γ=0 this includes any fixed k≥e or subpolynomial growing k. For any unit target A modp^k, let H_{p,k,A}(a,b) be the harmonic mass of its physical factorial contact indices in [u^a,u^b]. Then uniformly in A and such a k,
H_{p,k,A}(a,b) ≤ [ ((b−1−γ)^2−(a−1−γ)^2)/2 +o(1)] t²/(k u).      (2)
For clarity the o(1) is uniform when log k/log u−γ→0 with a specified vanishing tolerance; for any given k(p) satisfying it this condition holds. Proof: geometric windows [N,rN] ratio r>1 across this annulus, apply (1), and multiply by 1/N. The effective α=log(k u)/log(rN) remains in compact (0,1) because γ<a−1. The bound for each window is
(r−1)(log(rN)−log(k u))/(k u)+o(t/(k u))+1/N.
O_r(t) windows, uniform o sums to o(t²/(k u)). Sum 1/N≪_r u^(−a)=o(t²/(k u)) because ku=u^(1+γ+o) with 1+γ<a. Last partial window and log(rN) instead of logN add O_r(t/(k u)). Integrate linear logN−log(ku) over logN from at to bt with step log r, and send r→1 after u. This gives (2).

At critical C, by §1 for each fixed η>0 weighted almost all p have total actual menu e-depth annulus mass ≥(d_e−η)t²/u. Group these labelled indices by their actual unit factorial residue modulo p^k (each index has at most one menu label; a residue may correspond to one of the labels modulo p^e). If D_{p,k}(a,b) counts distinct residues, (2) and saturation give, for every fixed tolerance ρ>0, outside weighted o(T) exceptions,
D_{p,k}(a,b) ≥ (1−ρ)·(k/e)·rac{(b−1)^2−(a−1)^2}{(b−1−γ)^2−(a−1−γ)^2}
= (1−ρ)·(k/e)·rac{a+b−2}{a+b−2−2γ}.
Indeed choose η small in saturation and use uniform error in (2). All denominators positive since γ<a−1. Restrict instead to exact depth-e contacts from §1; same bound holds with k/e replaced by k/(e(e+1)) (ratio of d_e−d_{e+1} to d_e =1/(e+1)). For one fixed shift these exact depth contacts have nonzero first wild digit, and count of residue classes translates directly into distinct higher lift classes.

These are necessary arithmetic spreading conditions for a hypothetical critical-size actual bank (including abundant exact-depth hits). They do not exclude high fibres satisfying them, or provide an upper bound on the bank itself.
