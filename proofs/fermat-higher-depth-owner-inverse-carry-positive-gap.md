# General higher-depth pointwise dyadic owner bound, with a strict positive linear gap

1 January 2027,  This is a genuinely elementary actual norm-equation restriction for all fixed higher multiplicities, arbitrary residual index k and arbitrary cofactor. It extends the type of earlier sixth-exponent square-owner bounds to every fixed exponent h≥3, with a growing explicit baseline and a further positive linear gap. In depth three it gives n>(13/2+η_3)m, in depth four n>(8+η_4)m, in depth five n>(28/3+η_5)m. The constants η_h>0 exist by the elementary proof below, not an assumed moving-target irrationality theorem. For h=2 the baseline below is weaker than the existing 45/7 square-owner theorem, so the stated new range is h≥3. This does not eliminate arbitrary isolated square owners.

**Theorem.** Fix any integer base b≥2 and integer depth h≥3. Define

    C_h = h + min_{t∈Z, t≥2} [ t + (h−1_{t odd})/t ].

Then there exists η_h>0 (allowed to depend on b,h) such that for every sufficiently large positive integer m and all positive integers k,n,

    (1+k b^m)^h | b^n+1  implies   n>(C_h+η_h)m.

The minimum is finite and explicitly computable by inspecting integers around √h. It satisfies C_h≥h+2√(h−1), and C_3=13/2, C_4=8, C_5=28/3, C_6=32/3. In particular for actual repeated owner p with h fixed and v_b(p−1)→∞ (meaning largest integer m with b^m|p−1), this gives the corresponding strict upper on m/n, without requiring p prime or native. For true native p at the plus row it applies to any exact depth h≥3 and any residual cofactor. The statement is elementary, with no effective or ineffective use of Ridout.

## 1. Elementary setup and limiting inverse-digit bound

Put X=b^m, D=1+kX, N=b^n+1=D^h Q. We have n≥hm for large m, since D^h>X^h and N≤b^{hm−1}+1<X^h if n<hm. Hence Q≡1 modX. In fact Q≠1 for large m: if D^h−1=b^n, then

    (D^h−1)/(D−1)=1+D+...+D^{h−1}

is b-smooth. At every prime ℓ|b, LTE gives v_ℓ(D^h−1)−v_ℓ(D−1)=v_ℓ(h) because D≡1 mod sufficiently high ℓ-power (at ℓ=2, D≡1 mod4 suffices). Thus the displayed b-smooth integer is at most h, contradiction to D→∞. Therefore Q≥X+1.

For any fixed j with n≥(j+1)m, the inverse binomial congruence is exact:

    Q ≡ P_j(k,X) = Σ_{i=0}^j (−1)^i C_i k^i X^i  mod X^{j+1},
    C_i=binom(h+i−1,i).

Consider any sequence m→∞ of actual divisibilities with n/m bounded. Pass to a subsequence on which

    n/m→R,       log k/log X→κ≥0.

Such κ is bounded by R≥h(1+κ)+1 from N≥k^h X^{h+1}. If κ≥1 then R≥2h+1>C_h for h≥3 (test t=2 gives C_h≤h+2+h/2<2h+1). Hence for a putative sequence R≤C_h assume κ<1.

If jκ<1 and j+1<R, then P_j's last term dominates in absolute magnitude as kX→∞, and |P_j|=X^{j(1+κ)+o(1)}=o(X^{j+1}); its sign is (−1)^j. For even j its least positive residue equals P_j, giving Q≥X^{j(1+κ)+o(1)}. For odd j the residue is X^{j+1}+P_j, giving Q≥X^{j+1}(1−o(1)). Here j fixed and j+1<R guarantees the congruence along the sequence.

If κ=0, choose a positive even integer t' with R−2≤t'<R (exists since R≥h+1≥4, using the preceding even integer if R itself is even). Then j=t'−1 is odd, jκ<1, giving R≥h+t'≥R+h−2>R, impossible. Thus κ>0.

Choose the unique integer t≥2 with 1/t≤κ<1/(t−1), including equality at the lower endpoint. If t≥R, use the same even t'∈[R−2,R), so j=t'−1<t−1, jκ<1; again R≥h(1+κ)+t'>R. Thus t<R, and j=t−1 has jκ<1. If t is even, the odd-residue bound gives

    R≥h(1+κ)+t ≥ h+t+h/t.

If t is odd, the even-residue bound gives

    R≥(h+t−1)(1+κ) ≥ h+t+(h−1)/t.

Hence R≥C_h, establishing the baseline. If R=C_h, then all inequalities must be equalities: t realizes the stated minimum and κ=1/t. We next show that this boundary is IMPOSSIBLE, even if n−C_h m is unbounded but o(m). That will imply a fixed positive linear gap.

## 2. Exclude boundary when the minimizing t is even

Now assume a hypothetical sequence R=C_h and κ=1/t with t even. All subpower estimates in this section are as X→∞ along that sequence. We have

    k=X^{1/t+o(1)},       Q=X^{t+o(1)},
    P=P_{t−1}(k,X)<0,    |P|=X^{t−1/t+o(1)}<X^t.

Indeed the exponent of Q follows from N/D^h using R=h+t+h/t, and the stated P size follows from its dominant last term. The congruence modulo X^t thus gives

    Q=P+aX^t,     a a positive integer,    a=X^{o(1)}.

Because R>t+1 for h≥3, the actual inverse congruence modulo X^{t+1} is also available. Since t even, its tth binomial coefficient has positive sign, yielding the exact carry

    C_t k^t = c X + a,        c positive integer,   c=X^{o(1)}.

Positivity follows because C_t k^t=X^{1+o(1)} dominates a=X^{o(1)}, and integrality follows from congruence. Thus all three carry-height quantities here are controlled without assuming bounded carries.

Pass to a fixed residue of m modulo t. Set Y=b^{floor(m/t)}, so X=B_0 Y^t with fixed B_0=b^{m modt}. Let

    j=n−[t(h+t)+h] floor(m/t)=o(m).

This is an integer because R=h+t+h/t; b^j is a rational number whose logarithmic height is o(log Y), even if j negative. Define two POSITIVE real algebraic targets

    U=(c B_0/C_t)^{1/t},
    V=( b^j/(a B_0^{h+t}) )^{1/h}.

Their degrees are at most t,h, fixed, and their logarithmic heights are o(log Y): a,c are X^{o(1)}, and |j|=o(m). The exact carry gives

    k/Y = U (1+a/(cX))^{1/t}
        = U(1+O(X^{-1+o(1)})).

The exact norm equation also gives a SECOND approximation. Indeed

    N=(kX)^h a X^t (1+1/(kX))^h (1+P/(aX^t))
     = a k^h X^{h+t}(1+O(X^{-1/t+o(1)})).

Here P/(aX^t) has magnitude X^{-1/t+o(1)} and all other factors differ from 1 by strictly smaller orders. Since N=b^n+1 and b^n=b^j Y^{t(h+t)+h}, division and taking the positive hth root give

    k/Y=V(1+O(X^{-1/t+o(1)})).

Consequently |U−V|≤Y^{-1+o(1)}, because U,V have subpower height and X=B_0 Y^t. This is now an approximation BETWEEN two bounded-degree, small-height algebraic targets, not between one target and a large-height rational. If U≠V, its difference has degree≤th and logarithmic height h(U−V)≤h(U)+h(V)+log 2=o(log Y). The elementary Liouville height inequality at the selected archimedean embedding gives

    |U−V| ≥ exp(−th h(U−V)) = Y^{-o(1)},

contradicting the preceding bound. Hence U=V exactly for all sufficiently large terms. There is no moving-target approximation theorem here.

Let k₀=UY, a positive real number. By the definition of V and exact equality of targets we have

    a k₀^h X^{h+t} = b^n

EXACTLY. But the original product is strictly SMALLER than this leading target: the exact carry gives k/k₀=(1+a/(cX))^{1/t}=1+O(X^{-1+o(1)}), hence

    D^h/(k₀^h X^h) = 1+O(X^{-1+o(1)}).

On the other hand Q/(aX^t)=1−Δ with Δ=|P|/(aX^t)=X^{-1/t+o(1)} positive. Since t≥2, Δ≫X^{-1+o(1)} and Δ→0. Multiplying these two ratios gives a value strictly less than 1 for large X. Thus D^h Q<b^n, contradicting D^h Q=b^n+1. This finishes the even minimizer boundary, without a fixed a,c or fixed j assumption.

## 3. Exclude boundary when the minimizing t is odd

Suppose now t odd (necessarily t≥3), R=C_h=(h+t−1)(1+1/t), κ=1/t. Then

    k=X^{1/t+o(1)},       Q=X^{t−1/t+o(1)}<X^t,
    P=P_{t−1}(k,X)>0,    P=X^{t−1/t+o(1)}<X^t.

The exact congruence modulo X^t therefore becomes Q=P exactly (both positive and below the modulus). Again R>t+1 since h≥3. The next binomial congruence gives

    X | C_t k^t.

This forces a large fixed-base power into k. Choose a fixed C≥0 large enough that for every prime ℓ|b,

    t C v_ℓ(b) ≥ v_ℓ(C_t)+t.

Put L_0=floor(m/t)−C (positive eventually), Y=b^{L_0}. From t v_ℓ(k)≥m v_ℓ(b)−v_ℓ(C_t), it follows Y|k. After fixing m mod t, write

    X=B_0 Y^t,       k=cY,       D=1+K Y^{t+1},     K=c B_0,

where B_0=b^{m modt+tC} is a fixed positive integer and c is a positive integer X^{o(1)} (thus K=X^{o(1)}).

Let w=h+t−1. Since R=(t+1)w/t,

    j=n−(t+1)w L_0=o(m),    b^n=b^j Y^{(t+1)w}.

Clear any denominator of b^j by putting U=b^{max(j,0)} and V=b^{max(−j,0)}; both positive integers X^{o(1)}. The actual divisibility D^h|b^n+1 implies already D²|b^n+1. Multiply by V K^w to obtain

    D² | U (K Y^{t+1})^w + V K^w.

Since K Y^{t+1}=D−1, reduce modulo D²:

    D² | U (−1)^w(1−wD)+V K^w.

This is a signed integer of magnitude ≤U(1+wD)+V K^w = D X^{o(1)}+X^{o(1)}=o(D²), since D=X^{1+1/t+o(1)}. Therefore it must vanish. But that forces

    V K^w = U |1−wD| ≥ D

for large D (as U≥1,w≥1), while V K^w=X^{o(1)}, contradiction. This is an elementary exact carry/modulus lock without any approximation.

## 4. Positive gap conclusion

If there were no fixed η_h>0 valid for all sufficiently large m, choosing successive m→∞ with n/m≤C_h+1/j would produce a bounded sequence with limiting R≤C_h. Section 1 forces equality, and either parity of its associated minimizing t is contradicted by Sections 2 or 3. Thus some fixed positive linear gap exists. The proof does not specify an optimized numerical η_h; it can in principle be extracted by bounding the finite range of t, the exponent margins and the elementary Liouville degree/height constants. No ineffective Diophantine approximation theorem is used.

For actual native p with p=1+k b^m and h≥3, this is a pointwise genuine integer-divisibility restriction on the depth relative to v_b(p−1). It is strongest when the dyadic part of p−1 is large, and does not constrain generic depth-two isolated Wieferich owners with arbitrary small dyadic part. The earlier independent square-owner 45/7 bound remains stronger than this theorem's weaker h=2 baseline. No fixed-shift squarefree or arbitrary-owner exclusion is established.
