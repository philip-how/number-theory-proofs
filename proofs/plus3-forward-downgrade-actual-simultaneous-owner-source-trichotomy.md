# Three-forward exact downgrade stencil at an actual ordinary +3 square owner

31 December 2026. This is a genuinely same-family, forward-only owner-extension trichotomy. The original exponent may be well below the owner's tame order (ordinary singleton branch); no closeness of owner height to n, no center-density deletion, no eventual-squarefree assumption. Either a substantial dual-p-rank obstruction occurs in actual downgraded neighboring rows, or many genuine sources can be made repeated jointly with the original owner at its exact depth, or there is a bank of genuinely unliftable native depth-one contacts. It does not exclude the original singleton.

Let N_m=2^m+3. Fix any actual ordinary square owner p²|N_n, with p→∞ and Q_p(2)≠0 (Fermat quotient modulo p), and write
    d=ord_p(2), h=v_p(N_n)≥2,
    A=N_n/p², u=(2^d−1)/p.
Thus u is an integer p-unit, whereas A may or may not be a p-unit. Put H=floor(p/10), T=log H. Take all primes t∈(H,2H] except the at most one t for which n+d k≡0 modp for some k∈{t,2t,3t}. Call the resulting set R, M=|R|∼H/T. (The k's are distinct integers in (H,6H] across this prime t sample, since t>3, and 6H<p; d is a p-unit.)

All actual forward stencil rows are n+d t,n+2d t,n+3d t, in a genuine same-tame owner ray. Every such row has p exact depth one. For each type below the source l≠p is a prime dividing at least one of these actual rows and Q_p(l)≠0. Uniformly in the anchor n and p, at least one of the following holds for ≥(1/3−o(1))M distinct prime offsets t, each with a corresponding qualifying source in an actual stencil row:

1. **Dual p-rank obstruction.** At least (1/3−o(1))M distinct l satisfy p|ord_l(2) and p|ord_l(−3). They can be chosen distinctly per qualifying offset, and each appears in just one exponent of the integer parameter window n+d k, H<k≤6H.
2. **Simultaneous actual square-owner extension.** At least ≫log p distinct sources l admit infinitely many genuine rows N_m with
       v_p(N_m)=h exactly,   l²|N_m.
   Each such l separately can be jointly imposed with the ORIGINAL exact p depth; in fact its own exact repeated depth in any displayed qualifying repeated row can be preserved. If l is ordinary and l∤d, one can prescribe ANY exact depth e≥2 for l jointly with the original p depth. This does not claim simultaneous compatibility across all distinct l chosen from different offsets.
3. **Unliftable native contact escape.** At least ≫log p distinct sources l have Q_l(2)=0 but Q_l(3)≠0. Every such displayed contact has exact depth one; l² never divides ANY N_m. These are genuine actual native depth-one contacts, with p∤ord_l(2) and Q_p(l)≠0.

All constants absolute for 2,3. Branches may overlap in their overall consequences. Proportional offset incidence does not mean each distinct source from branches 2/3 occurs at only one offset.

## 1. Exact forward ratios and injective rational wild stencil

For 1≤k<p,
    U_k=N_(n+dk)/p
       =[ (p² A−3)(1+pu)^k+3 ]/p
       ≡ −3ku+p(A−3 binom(k,2)u²) (mod p²).
The leading −3ku is a unit, proving the exact p-depth-one downgrade in every displayed row. For c=2,3 and allowed t,
    U_(ct)/(c U_t)
       ≡ 1+p[(c−1)ut/2+(1−1/c)A/(3ut)] (mod p²).
This follows by dividing the previous expansion by its leading −3ku; all denominators are local units (p≥5). Apply Q_p(1+pz)=−z (mod p) and Q_p of a ratio equals difference. The linear combination four times the c=2 relation minus three times the c=3 relation cancels A/t and leaves exactly ut. In other words
    4 Q_p(U_(2t))−3 Q_p(U_(3t))−Q_p(U_t)
        = ut + 4 Q_p(2)−3 Q_p(3) (mod p).
The right side is injective on R since u≠0 (mod p) and t<p. This identity is valid at every original depth h≥2; no higher digit approximation or conjectural wild distribution needed.

For every ordinary or native actual source l≠p with Q_p(l)≠0 put
    E_l(t)=4 v_l(N_(n+2dt))−3 v_l(N_(n+3dt))−v_l(N_(n+dt)).
Only finitely many l are involved; p is absent from U_k. Then the E_l vector determines the displayed injective Q_p stencil, and for uniform t∈R its Shannon entropy is log M.

## 2. Four source groups, with one negligible exceptional group

Write d_l=ord_l(2). Partition all sources (zero coordinates can be omitted) as follows:

- B: p|d_l, regardless of ordinary status.
- C: p∤d_l and either l is ordinary with l∤d, OR l has some actual repeated contact (depth≥2) among the displayed rows, regardless of ordinary status.
- U: p∤d_l, l nonordinary to base2, and no actual repeated contact in the displayed rows.
- X: all remaining sources: p∤d_l, l ordinary, l|d, and no displayed repeated contact.

For a nonordinary l, Q_l(2)=0. A true depth-two hit immediately forces Q_l(3)=0. Conversely if both quotients are zero and there is a tame contact 2^m≡−3 mod l, the two units 2^m and −3 with the same mod-l residue are both in the prime-to-l Teichmüller subgroup of (Z/l²Z)^×, where reduction modulo l is bijective, so they coincide mod l². Thus group U is precisely the actual nonordinary contact sources (in its p∤d_l sector) with Q_l(3)≠0. Every tame contact for such l is depth one, at every exponent (not merely in our sample).

For X, the three valuations in E_l are all binary indicators (no repeated contact anywhere sampled), so its coordinate entropy is ≤3 log2. There are at most omega(d)=O(log p/loglog p) such l (since d|p−1 and product of r distinct primes ≥(r+1)!), giving o(T) total entropy.

The three remaining group vectors B,C,U by entropy subadditivity therefore contribute at least (1−o(1))T combined JOINT entropy. Some group has entropy ≥(1/3−o(1))T.

For any vector over the M equiprobable t's, if it is nonzero only on J distinct offsets, its entropy is ≤log2+(J/M)log M. Thus this selected group is nonzero on ≥(1/3−o(1))M distinct t. Nonzero E_l entails at least one genuine l|N_(n+jdt) among j=1,2,3. The group-specific conclusions below produce the remaining prime-depth and distinctness assertions.

## 3. Dual p-rank group B

The reduced tame order of G=2^d modulo l is rho_l=d_l/gcd(d_l,d). If p|d_l then p|rho_l, since p∤d. The contact condition G^k≡−3·2^(−n) mod l lies in a single class modulo rho_l whenever nonempty. Thus it hits at most one integer k in (H,6H], length less than p, and consequently at most one unique sampled offset t. Every l in B, when nonzero, can be assigned only to this one t. If the vector contributes large joint entropy, the active offsets therefore supply distinct l, at least (1/3−o(1))M of them.

At the displayed contact m=n+d k, the target order is ord_l(−3)=d_l/gcd(d_l,m) because −3≡2^m. By the excluded-zero-exponent choice of R, p∤m. Hence p divides BOTH orders, proving branch 1. In particular every such l>p. The exclusion of at most one t was essential only for this second order assertion, not for entropy injectivity.

## 4. Group C: genuine simultaneous extension preserving the original p exact depth

The original p exact depth h is preserved on its residue class n modulo d p^h: this modulus is the full order of 2 modulo p^(h+1) by ordinariness. Thus every exponent in that class retains v_p(N_m)=h (not merely ≥h).

Take l in C with a genuinely repeated contact at an actual displayed exponent m0=n+d k (any depth v=v_l(N_m0)≥2). Let s=v_l(2^(d_l)−1). Modulus
    D_l = d_l l^max(v+1−s,0)
is exactly the order of 2 modulo l^(v+1). Every exponent in class m0 mod D_l therefore preserves the exact l depth v. Since p∤d_l and l≠p, p∤D_l, and
    gcd(d p^h,D_l) divides d.
But m0−n=d k, so the two classes are compatible by generalized CRT. Infinitely many positive exponents m have both v_p(N_m)=h and v_l(N_m)=v.

If l is ordinary with l∤d (whether currently repeated or simple), choose any actual displayed contact m0 with l|N_m0. Its tame class m0 modulo d_l admits lifts of any exact depth e≥2, since each ordinary modulo-l subgroup contact has a unique full lift class mod d_l l^(e−1), and exactly one excluded further digit mod d_l l^e. Select a representative m_e in a desired exact e class mod d_l l^e. Then
    gcd(d p^h,d_l l^e)=gcd(d,d_l)
because p∤d_l, l≠p, l∤d. This divides m_e−n (the former preserves m0 modulo d_l, and m0−n is a multiple of d). Thus CRT imposes the chosen exact e depth with the original exact p depth h, in infinitely many true same-family rows.

All these arguments use actual source contacts, not merely congruences from a projection prime. Further, if a single displayed row contains several genuine repeated sources from C, their exact depths can all be preserved jointly in the same CRT argument: combine their periods by lcm, still p-free, and the same displayed exponent determines the joint class. No such simultaneous claim is made for simple-source lifts or contacts drawn from incompatible distinct rows.

## 5. Uniform per-source entropy on a moving tame progression

It remains to show that either C or U, if carrying large joint entropy, has ≫log p distinct sources, despite the moving base G=2^d and arbitrary anchor n. For each source l, let rho=d_l/gcd(d_l,d). The tame hit class of k for N_(n+dk) is a single class modulo rho. Choose a positive representative k0 of that class. Let s'=v_l(G^rho−1), w=v_l(N_(n+d k0)). On the contact class the baseline valuation is min(s',w), and if w<s' all contacts have that fixed depth; otherwise the excess≥j for j≥1 is at most one exponent class modulo rho l^j by exact order lifting. This follows by writing k=k0+rho z and applying LTE to G^(rho z); it applies also when some selected k<k0.

For each stencil position k=c t with c∈{1,2,3}, the resulting class of t, when nonempty, has reduced period rho_c=rho/gcd(rho,c) for tame contact, and period rho_c l^j for excess layer j (since l≥5 and l∤c). All these are exact period upper descriptions even if not all classes are populated. The same elementary layer-entropy estimate as in the [neighbor entropy notes](plus3-pointwise-neighbor-exact-once-ordinary-native-repeat-entropy-trichotomy.md) now applies uniformly with parameter interval t∈(H,2H] and |R|∼H/log H: BT through modulus sqrt H gives baseline hit probability O(1/phi(rho_c)), deeper layer probabilities O(1/[phi(rho_c) l^j]); their binary entropy sum is O(log(2phi(rho_c))/phi(rho_c)). At larger moduli, integer counting gives tail probability O(log(2H)/sqrt H) and the variable has at most M attained values, independently of n,d,s', so tail entropy O((log H)^2/sqrt H). If rho_c>sqrt H, the entire valuation is such a rare-tail variable. In all cases

    ENT(v_l(N_(n+c d t))) ≪ 1

uniformly in all anchors and primes. Consequently ENT(E_l)≪1 by subadditivity, over the three positions (coefficients 4,−3,−1 do not matter). If C or U has JOINT entropy ≥(1/3−o(1))T, its distinct active-source count must be ≫T≈log p. This proves the remaining cardinal assertions.

## 6. Scope

Unlike the previous symmetric short-window result, these actual forward rows all retain the original *tame* contact and downgrade its ordinary p to exact depth one, whether d<n or d≫n. All sources in C genuinely transfer to repeated contact compatible with the original exact p depth, branch B displays the actual p-primary rank obstruction to this CRT transfer, and U consists of genuinely unliftable exact-once contacts. The three-forward identity cancels the entire original residual square cofactor A/t, so no profile or size restriction on A.

The simultaneous extension branch does not refute an isolated p² at its original row. The other two branches remain unconditionally possible. In particular no statement that an arbitrary +3 row eventually has a fixed cover, or that infinitely many true +3 rows are squarefree, follows.
