# Exact low-degree mixed-radical numerators and resultant depth gap

AI-assisted, internally audited proof note, 27 December 2026. Actual independent fixed shift +3 (more generally any fixed positive odd squarefree c), genuine p² owner at p>2n. This is the mixed-radical analogue of the native digit resultant-gap theorem, not a singleton exclusion. It uses the already published mixed-radical local lattice and coset theorem (a3c05cf786b187733b580ed675d7df21997fa0ce).

## 1. Set-up and exact natural lattice shift
Let c≥1 be odd squarefree, A=2^n+c, p>2n, p∤2c, h=v_p(A)≥2. No ordinary assumption. Choose s∈[1,p−1] with ns≡−1 modp, k=(ns+1)/p≥1. Set a=2c^s, λ=a^(1/p), K=Q(λ). The integral natural lattice Λ has basis η_i=λ^i/c^floor(si/p), 0≤i<p. From actual p², q_p(a)=0, so the maximal O has [O:Λ]=p with two degree-one p branches P1,P2 of indices 1,p−1, and ω=(λ−a)^(p−1)/p represents nonzero quotient, reducing to 0,−1 at P1,P2. At r=si modp, let
 i_r=pe_r−nr, e_r=ceil(nr/p), 0≤r<p,
and write H_r=η_{i_r}. In particular H_0=1, H_{p−1}=η_n=λ^n/c^(k−1), e_0=0,e_{p−1}=n. Use F=c+H_{p−1}=c(1+λ^n/c^k); Norm(F)=c^(p−1) A since p odd, gcd(n,p)=1. For r≥1 put ε_r=e_r−e_{r−1}∈{0,1}. Then the exact multiplication rule is
   H_{p−1}H_r = c·2^{ε_r} H_{r−1}  (1≤r<p), 
   H_{p−1}H_0=H_{p−1}.
Indeed i_r+n=i_{r−1}+p ε_r; the floor carry in si_r/p and sn/p is exactly one when r≥1 since r+(p−1)≥p. The λ^p factor is 2c^s and the denominator floor shift cancels its c^s, leaving c·2^ε. At r=0 there is no wrap or carry.

At each p branch F has exact valuations h−1,1. To see this let λ_0 be Q_p root of a with residue a, α=λ_0^n/c^k, α^p=2^n/c and α≡−1 modp by tame actual −c≡2^n. For p odd, v_p(1+α^p)=v_p(1+α)+1=h, so v_{P1}(F)=h−1. In ramified branch λ=λ_0ζ_p, λ^n/c^k=αζ_p^n. The term α(ζ_p^n−1) has normalized valuation1, whereas 1+α has normalized valuation (h−1)(p−1)>1, so v_{P2}(F)=1.

## 2. Short exact numerator in every separating coset
Fix j∈{1,...,p−1}. Let b_r be the centered integer representative in [−(p−1)/2,(p−1)/2] of j(−1)^r2^{−e_r} modp. Every b_r is nonzero. By published coefficient simplification (squarefree c gives M(r)=1), 
  γ_j=(1/p) Σ_{r=0}^{p−1} b_r H_r ∈ O
lies in the coset jω+Λ, so its two branch residues differ by −j. For r≥1, 
  b_{r−1}+2^{ε_r} b_r ≡0 modp.
If ε_r=0, both centered and opposite residues, so sum=0. If ε_r=1, the sum has absolute value <3p/2 and is a multiple of p, thus in {−p,0,p}.
Multiplying by F using (1) produces U_j=Fγ_j, with integral natural coefficients:
   U_j = Σ_{r=0}^{p−2} (c/p)(b_r+2^{ε_{r+1}}b_{r+1}) H_r
            + (c b_{p−1}+b_0)/p · H_{p−1}.
The wrap coefficient is integral by 2^n≡−c modp, b_{p−1}≡j2^{−n} and b_0≡j; its absolute value is <(c+1)/2. Interior coefficients are 0 or ±c and vanish except when ε_{r+1}=1. There are exactly n jump positions, one for each e=0,...,n−1. At the jump from e to e+1 one has r=floor(ep/n), so i_r=pe−n floor(ep/n) is in [0,n−1]. Since gcd(n,p)=1 these jump basis indices are precisely 0,...,n−1 without repetition. Wrap basis index is n. Therefore U_j is not just n+1 sparse: it is an exact weighted polynomial of DEGREE≤n in λ,
    U_j = Σ_{i=0}^{n} u_i η_i,
with u_i∈{−c,0,c} below n and |u_n|<(c+1)/2. This holds even when p exponentially exceeds n.

## 3. Integer rational evaluation identity and actual resultant gap
Define the additive integer evaluation E(H_r)=(-1)^r 2^{e_r}. It is a ring evaluation modulo A on Λ: c is invertible modulo A, and taking λ→(-1)^s 2^k gives λ^p→2c^s and λ^n→−c^k modulo A (use 2^n≡−c and sn=kp−1). Also λ^{i_r}=λ^{p e_r−nr}→(-1)^r2^{e_r} c^{s e_r−k r}; floor(si_r/p)=s e_r−k r, hence H_r→(-1)^r2^{e_r}. The displayed additive evaluation gives the exact identity
 E(U_j)= (c/p) Σ_{r=0}^{p−2}(b_r+2^{ε_{r+1}} b_{r+1})(−1)^r2^{e_r}
                 +((c b_{p−1}+b_0)/p)2^n
        =(c(b_0−b_{p−1}2^n)+(c b_{p−1}+b_0)2^n)/p
        =(A/p)b_0.
Here the first sum telescopes since e_{r+1}=e_r+ε_{r+1} and consecutive signs are opposite; p−2 is odd. Thus E(U_j) loses exactly one p-power, while Norm(U_j)=c^(p−1) A·Norm γ_j contains A and keeps at least h p-powers.

We can achieve EXACT gap in EVERY nontrivial coset, not merely half: add t∈{0,1,2} to γ_j. At most two of these distinct residues modulo p are forbidden by either branch zero, so select t giving units at both P1,P2. Set γ_{j,t}=γ_j+t and U_{j,t}=U_j+t F. This only changes coefficients at η_0 and η_n by tc,t respectively; degree remains ≤n and coefficients bounded by 3c and (c+5)/2. Crucially E(F)=c+2^n=A exactly, not zero as an integer. Hence E(U_{j,t})=(A/p)(b_0+tp), and b_0+tp is an integer unit modp. Thus
  v_p(E(U_{j,t}))=h−1,   v_p(Norm U_{j,t})=h.
All p−1 chosen U_{j,t} are distinct since E mod A distinguishes b_0 modp, and all are nonzero. The exact norm equals c^(p−1) A times an ordinary integer p-unit; no squarefree cofactor assumption.

The low-degree polynomial with weighted coefficients is an actual numerator resultant barrier. Unweighted rational coefficient denominators c^floor(si/p) may be large and cannot be discarded. Although degree ≤n and bounded weighted coefficients, the house of U/F need not be small: f near its complex zeros can amplify the quotient, and the known mixed-radical separator lower bound √(p/logp) remains consistent. No generic owner exclusion or claim that E is multiplicative over integers. Section 4 handles nonsquarefree c explicitly.

## 4. General fixed positive odd shifts: bounded extra monomials

For nonsquarefree odd c use C=rad(c), w_ℓ=v_ℓ(c), p>max w_ℓ, and the published natural basis η_i=λ^i/∏ℓ^floor(s w_ℓ i/p). Keep r,e_r,i_r,H_r as above; M(r)=∏ℓ^floor(w_ℓ r/p) is a divisibility chain, M(0)=1,M(p−1)=c/C. The exact η_n=C λ^n/c^k, and F=C+H_last has Norm F=C^p A/c. Its valuations at p branches are h−1,1 exactly as before, since multiplying 1+λ^n/c^k by C is a p-unit. For r≥1 put k_r=M(r)/M(r−1); each k_r divides C, because w_ℓ<p makes each floor increment 0 or1. Multiplication gives
   H_last H_r=(C/k_r)·2^ε_r H_{r−1},  H_last H_0=H_last.
Indeed the fractional valuation of η_n at ℓ is (p−w_ℓ)/p, and that of H_r is (w_ℓ r modp)/p. Their carry occurs iff (w_ℓ r modp)≥w_ℓ, equivalently there is no floor jump in floor(w_ℓ r/p) from r−1 to r. Thus the tame factor is exactly C/k_r. The 2 factor is unchanged.

Use centered b_r≡j(−1)^r 2^(−e_r) M(r) modp and γ_j=p^−1 Σ b_r H_r the published integral representative of coset j. Then k_r b_{r−1}+2^ε_r b_r≡0 modp. U_j=Fγ_j has coefficients
   (C/k_{r+1})(k_{r+1} b_r+2^ε_{r+1} b_{r+1})/p (r<p−1),
   (C b_last+b0)/p at r=p−1.
All are integers: inner multiple of p, C/k integer; wrap since b_last≡j 2^−n M_last≡−j/C modulo p. They are bounded by a constant depending only on c, e.g. absolute ≤(3C+2)/2. Whenever ε_{r+1}=0 and k_{r+1}=1 the numerator is opposite centered representatives and exactly zero. Thus U_j has degree≤n EXCEPT at most Σ w_ℓ additional natural monomials (where M(r) changes), each bounded coefficient. The same support/degree property holds after adding tF, since F only has indices 0,n.

Define integer evaluation
   Etilde(H_r)=(M_last/M(r))(−1)^r 2^e_r.
This is additive and modulo A equals M_last times the genuine ring evaluation λ→(−1)^s2^k. Indeed the tame denominator contributes M(r) to the previous calculation, giving H_r→(−1)^r2^e_r/M(r), valid as inverses since gcd(c,A)=1. Integer Etilde(F)=M_last C +2^n=A. Telescoping in U_j uses 1/(k_{r+1} M(r))=1/M(r+1), and M(0)=1. Explicitly, dividing Etilde(U_j) by M_last gives
    (C/p)(b0−b_last 2^n/M_last) + (C b_last+b0)2^n/(p M_last)
     =(b0/p)(C+2^n/M_last),
so Etilde(U_j)=(A/p)b0. As before choose t∈{0,1,2} to make γ_j+t a unit at both p branches. Then Etilde(U_{j,t})=(A/p)(b0+tp) has v_p=h−1 and Norm(U_{j,t})=(C^p A/c) Norm(γ_j+t) has v_p=h exactly. All p−1 cosets give distinct numerator elements. This extends the exact depth gap to ALL fixed positive odd shifts without the pure degree≤n assertion outside squarefree c, with only a bounded number of exceptional higher degree monomials. Even shifts normalize by stripping fixed powers of2 as in published mixed-radical separator theorem. No singleton exclusion.


## 5. Exact branch residue derivative formula (all fixed odd c)

The same sparse numerator gives an explicit linear-branch and ramified-branch residue formula, without algebraic p-adic approximations. Let u=(-1)^s2^k (the rational evaluation representative in §3), z=−2^n/c=1−A/c. Then λ_0,u≡a modp, where λ_0 is the Q_p root. For each basis index i=i_r, using ki=e_r+n floor(si/p), parity si−floor(si/p)≡r, and the general denominator formula, the exact rational value is
   H_r(u)=(-1)^r 2^{e_r} z^floor(si_r/p)/M(r).
The exponent is a nonnegative integer. Since z≡1 mod A in Z_p (indeed in Z[1/c]), H_r(u)≡Etilde(H_r)/M_last mod A. Thus the identity Etilde(U_j)=(A/p)b0 gives
   U_j(u)/(A/p) ≡ (C/c)b0 modp.
All divisions by A/p here take place on rational p-integral quotients; coefficients of U_j are p-integral since p∤c.

Also F(u)=C(1−z^k) with 1≤k≤n<p, so v_p(F(u))=h by LTE, whereas F(λ_0)/(A/p)≡C/c modp: writing α0=λ_0^n/c^k,
   (A/c)/(1+α0)=Σ_{j=0}^{p−1}(-α0)^j ≡p modp²
since −α0≡1 modp and p odd. The derivative F′(u)≡−Cn/u modp is a unit. Hence Taylor at u (λ_0−u≡0 modp) gives v_p(λ_0−u)=h−1, and division by A/p yields
   (λ_0−u)/(A/p) ≡−u/(cn) modp.
Now Taylor U_j at u, divide by A/p, then divide F(λ_0)/(A/p), noting higher-order terms vanish modulo p because 2(h−1)>h−1. With R_j,R′_j denoting γ_j residues on P1,P2 respectively, obtain
   R_j ≡ b0 − (u/(C n)) U′_j(u) modp,
   R′_j ≡ −(u/(C n)) U′_j(u) modp.
The second identity uses exact difference −j≡−b0 from the index-p coset. Rational derivatives are computed at u modulo p using denominators prime to p. Replacing U_j by U_j+t F changes the derivative by tF′ and adds t to both branch residues, confirming the explicit selection t∈{0,1,2} for exact depth gap. No multiplicative integer evaluation assertion beyond modulo A is used, and the derivative is of the actual rational polynomial in λ with its natural denominators, not of its signed binary evaluation polynomial.
