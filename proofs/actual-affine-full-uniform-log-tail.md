# Uniform empirical logarithmic size tail for the complete actual affine squarepart

2 January 2027. AI-assisted partial proof. Let coprime integers a≥2, |c|>1 and a fixed primitive affine form un+v (u≥1, gcd(u,v)=1) be given. For each odd p∤ac put W_p(n)=v_p(a^n+c), d_p=ord_p(a), w_p=v_p(a^{d_p}−1), h_p=min(W_p,w_p), L_p=max(0,W_p−w_p). Define
    T_{u,v}(n)=∏_{p|un+v} p^{L_p(n)}
over odd primes. Omit any zero affine row and, if N_n=0, that single row; the latter cannot occur for coprime a,c with |c|>1. The complete odd squarepart S_{u,v}(n)=∏_{p|un+v} p^{floor(W_p(n)/2)} satisfies
    P_X(log S_{u,v}>L) ≪ L^(-1/3)/log L
uniformly in X≥1 and large L, where P_X is uniform over n≤X. In particular the log-moments of order 0<t<1/3 are bounded uniformly in X. The same applies to a fixed finite menu (each coordinate or fixed product) with menu-dependent constants. The bound has no X-dependent total-variation error and includes high genuine surplus even at unknown nonordinary p.

## 1. A uniform-in-threshold physical local surplus estimate
Set E_X(t)={there exists an odd p|un+v with L_p log p≥t}. For real t≥2 and X sufficiently large we prove
    P_X(E_X(t)) ≪ exp(−t/2)+X^(-1/3)/log X.                 (1)
For p≤Y=X^{2/3}, put j_p=ceil(t/log p)≥1. The condition L_p≥j_p is exactly a congruence to zero modulo p^{w_p+j_p}, whose phase is empty or a single residue class modulo d_p p^{j_p}. Thus its empirical event, further restricted by the affine condition, costs at most 1/(d_p p^{j_p})+1/X. Summing rounding costs O(π(Y)/X)=O(X^-1/3/log X).

The sum of local main terms over ALL p is O(e^-t/2). Indeed for p≤e^{t/2}, since p^{j_p}≥e^t, sum at most e^{t/2} e^-t. For e^{t/2}<p<e^t, j_p≥2 and sum of 1/p² at most O(e^-t/2). For p≥e^t with j_p=1 (including an exact endpoint) sum 1/(p d_p) over supporting primes at most O(e^-2t/3), by the rank-two reciprocal-support inventory from actual-affine-index-squareowner-profile.md. Only actual supporting primes appear; empty congruences cost nothing and the rounding over all primes is a valid upper bound.

For p>Y the affine marker argument from the same reference gives O(X^{2/3}/log X) physical incidences even for first contacts, irrespective of depth. Namely n with un+v>0 has un+v=pk, k≪X^{1/3}; mod p, a^{k−v}≡(−c)^u, so p divides a nonzero rational marker of log height O(1+k), after clearing denominators. Every p>Y marker divisor costs log Y in its factorization, and p,k determine n. Sum O((1+k)/log X) over k. There are only finitely many remaining n with negative affine form; their total high support is O(1), and zero rows are omitted. This completes (1), with bounded X handled by increasing constants.

## 2. Uniform total actual surplus
The number K of affine odd squareowner primes dominates the support of T_{u,v}; the affine index-factor Kim tail (actual-affine-index-squareowner-profile.md, Part 1) implies
    P_X(K>k)≪exp(−b k log_2 k)
uniformly X, by the lower bound on the product of k distinct primes. If log T_{u,v}>L, then log |N_n|>L, since T_{u,v} divides |N_n|. Thus X≥c_0 L for sufficiently large L. Take k=ceil(C_0 log L/log_3 L), so the large-K event costs O(L^-2), with fixed C_0 large enough. On K≤k, any log total >L requires E_X(L/k). By (1),
    P_X(log T_{u,v}>L)≪ L^-2 + exp(−L/(2k)) + X^-1/3/log X
                         ≪ L^-1/3/log L.
The event is empty for smaller X by the N_n height bound. No finite modulus or X-dependent total variation cutoff was used.

## 3. Combine genuine surplus and native plateau, and include p=2
Every full squarepart exponent is at most h_p+L_p, and only square contacts occur. The native affine mass A=∏_{p|un+v,W_p≥2}p^{h_p} has uniform actual logarithmic tail O(L^-3/2) by native-plateau-dyadic-occupancy-no-log-tail.md, §5. Since S_{u,v}≤A T_{u,v}, a union bound at L/2 proves the stated full odd squarepart bound.

If 2∤ac and p=2 is included, its own valuation W_2 has uniformly bounded log-tail O(2^-ct + 1/X) for threshold W_2 log 2>t from the elementary lifted order of an odd a>1 modulo 2^h at sufficiently large h. The event is impossible when X<c t by the N_n size bound, so uniformly it is O(1/t), smaller than the derived odd tail. If 2|ac it cannot divide N_n by coprimality. Thus the complete full squarepart including p=2 obeys the same uniform bound. Finite-menu consequences follow by union bounds. Integrating t L^{t−1} P(log S>L) gives bounded moments for 0<t<1/3.

This is a fixed-affine supported theorem, not an unrestricted global empirical surplus bound. It gives no squarefree-infinitude result and does not remove non-affine actual owners.

## 4. Polynomial growing menus: uniform genuine surplus without the index-factor Kim tail
Let M(X) consist of all primitive pairs 1≤u≤U, |v|≤V with U≤X^α, V≤X^β, where α<1/3 and α+2β<1 (fixed nonnegative α,β). On row n let T_M use each genuine surplus prime only once if it occurs on any menu line. Set
    η = min(1/3−α, 1−α−2β)>0.
Uniformly X≥1 and sufficiently large L,
    P_X(log T_M>L)≪ L^(-η)/log L.                         (2)
This differs from the strong Haar-tail-plus-TV estimate for polynomial menus; it is a decaying tail in L uniformly over X, with no residual err(X). It also bounds all ordinary squareparts across the menu.

Here is a proof that does not require a uniform menu-sized all-owner support Kim estimate. As T_M divides N_n, the event is empty unless X≥c L. Put θ=2/3+α<1 and Y=min(L^{2/3},X^θ), so Y≍L^{2/3} or larger up to fixed multiplicative constants when X≥c L; in fact min ensures Y≍L^{2/3}. The global genuine-surplus contact by itself fixes a single residue class modulo p d_p, independent of the affine line or w_p. The menu support above Y but at most X^θ therefore costs O(Y^-2/3 + π(X^θ)/X). For p>X^θ, the nonzero marker a^t−(−c)^u with t=k−v and un+v=pk bounds all high menu rows (see actual-affine-surplus-Kim-tail-growing-menu.md). Since p>2V for large X, the lifted contact fixes n mod p and hence at most one v per p,u,t. This high count is O((U³ X^{2−2θ}+UV²)/log X) before normalizing. Discard at most V rows n≤V to ensure positive affine forms; their probability X^{β−1} is smaller than X^-η/log X. With this θ, π(X^θ)/X and normalized first high term both cost O(X^{-(1/3−α)}/log X), and the other high term costs O(X^{-(1−α−2β)}/log X). Hence altogether
    P_X(any T_M support p>Y) ≪ Y^-2/3 + X^-η/log X.
This argument is uniform even for all polynomially many affine lines, since it used the lifted residue and a single v for each high marker.

On its complement at most π(Y)≤Y primes contribute. Thus log T_M>L forces a p≤Y with L_p logp>L/Y. The same exact surplus congruence and local main-term sum as §1, ignoring the menu predicate, costs O(exp(−L/(2Y))+π(Y)/X). Since X≥cL and Y≍L^{2/3}, this is O(exp(−c' L^{1/3})+L^-1/3/log L). The high-support terms above are O(L^-4/9+L^-η/log L), and η≤1/3. This gives (2). For 0<t<η the log-moments of T_M are uniformly bounded. In particular for a fixed affine form α=β=0 gives the prior surplus-tail bound by this shorter argument with no Kim input. The method says nothing about whole native plateaus on polynomial menus.
