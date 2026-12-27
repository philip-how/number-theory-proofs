# Rank-side Wieferich depth transfer in actual native dyadic rows

*AI-assisted research note, 27 December 2026; internally checked.* This differs from exact native companion depth transfer at the owner prime: here the p-adic prime is the prime rank r itself, which may be a previous native square owner along a hypothetical Wieferich branch. No input beyond elementary valuations and r-adic logarithm.

Fix a dyadic integer P≥1, put B=2^P, C=2P, F=B+1. For odd prime r>F, let
\[
M=\frac{B^r+1}{F}=\prod_i p_i^{e_i}
\]
be the actual integer factorization. Every p_i is a native prime of order ord_{p_i}(2)=Cr, and p_i=1+Cr t_i with positive integer residual index t_i. Indeed a prime dividing B^r+1 has order a divisor of Cr but not of Pr; because r is prime and P a power of two, the order is C or Cr. Primes of order C divide F, and LTE gives v_p(B^r+1)=v_p(F)+v_p(r)=v_p(F) for those primes, as r>F. No such prime divides M. Thus p_i>Cr and p_i≠r. Also e_i<r for all sufficiently large r depending only on P, since e_i log p_i≤log M<Pr log2+O(1) and log(Cr) eventually exceeds P log2. In particular r∤e_i. For the depth statements below assume r is so large (or just assume r∤e_i for all i).

Write
\[
h=v_r(2^{r-1}-1),\qquad f=\frac{2^{r-1}-1}{r^h}\in\mathbf Z,\quad r\nmid f.
\]

## 1. Exact rank-side logarithmic identity and all depths

We have the elementary identity
\[
M=1+\frac B F\big((1+r^h f)^P-1\big).
\tag{1}
\]
Since r∤BPF, LTE gives v_r(M−1)=h exactly. Over Z_r, all factors p_i and M lie in 1+r Z_r, so the convergent r-adic logarithm yields
\[
\boxed{\ \sum_i e_i\log_r(1+Cr t_i)=\log_r\left(1+\frac B F\big((1+r^h f)^P-1\big)\right).\ }\tag{2}
\]
In particular for every positive integer m the full moment recurrence modulo r^m is
\[
\sum_{j=1}^{2m}\frac{(-1)^{j+1}(Cr)^{j-1}}{j}\sum_i e_i t_i^j
\equiv \frac{1}{Cr}\log_r\left(1+\frac B F\big((1+r^h f)^P-1\big)\right)\pmod{r^m}.
\tag{3}
\]
The right-hand side is in Z_r. The displayed finite truncation is valid even for m≥r: for r≥3, v_r(j)≤(j−1)/2, so for j≥2m+1 the valuation j−1−v_r(j) is at least m. If m≤r−2, one may simply truncate at j=m, because j≥m+1 but j<r supplies valuation≥m, and for j≥r the minimum of j−1−v_r(j) is at least r−2 (write j=r^a b; for a≥1, r^a−1−a≥r−2). The right-hand side also admits the convergent logarithm series of (1), so (3) is an exact computable congruence at every depth.

The first nonzero rank-side digit is
\[
\frac{\log_r M}{Cr}\equiv r^{h-1}\frac{B}{2F} f\pmod{r^h},
\tag{4}
\]
because (1) gives M−1≡(PB/F)r^h f mod r^{h+1} and log_r M≡M−1 in that precision.

Put d=1+min_i v_r(t_i). Each log term e_i log_r(1+Cr t_i) has exact r-depth 1+v_r(t_i) since r∤Ce_i. Thus necessarily d≤h. Taking the lowest digit of (2) gives
\[
\sum_{i:v_r(t_i)=d-1}e_i\frac{t_i}{r^{d-1}}
\equiv
\begin{cases}
0 & d<h,\\
\dfrac{B}{2F} f & d=h
\end{cases}\pmod r.
\tag{5}
\]
If d<h, the minimum must occur at at least two distinct actual primes, since every summand is a unit modulo r. If d=h, the sum is nonzero, with the indicated common Fermat digit. Identity (4) also shows that the same f governs every fixed dyadic color at a common rank r, with only the explicit factor B/(2F) changing.

For all sufficiently large r, if h≥2 then the second moment specialization is
\[
\sum_i e_i t_i-Pr\sum_i e_i t_i^2
\equiv r\frac{B}{2F} f\,\mathbf1_{h=2}\pmod{r^2}.
\tag{6}
\]
This uses (3) with m=2 (r>3); if h≥3 the right-hand side vanishes at this precision.

## 2. Kummer-splitting and actual singleton consequences

For any s≥1, by the cyclic group F_{p_i}^× the element 2 is an r^s-th power modulo p_i exactly when r^s|t_i **provided r^s divides p_i−1**. If r^s does not divide p_i−1, the correct criterion reduces to gcd(r^s,p_i−1)|t_i, i.e. v_r(t_i)≥min(s,1+v_r(t_i)); this is equivalent to v_r(t_i)≥s anyway, since min(s,1+v)=v+1 when s>v. Hence the stated equivalence holds without an extra assumption. Equivalently r^s|t_i iff p_i splits completely in Q(ζ_{r^s},2^{1/r^s}), since then p_i≡1 mod r^s and the power congruence holds; p_i is unramified because p_i∤2r.

If h≥2 (the prime rank r is itself Wieferich), then (5) says that the set of native primes where 2 is not an r-th power is either empty or contains at least two distinct primes. More generally for any s<h, if any t_i is not divisible by r^s, there must be at least two actual native primes with the minimum index valuation (<s). This is exact even when some factors repeat.

Suppose in particular M=p^e Q is an actual singleton, e≥2, Q squarefree and coprime to p. For any 1≤s<h, if every ordinary q|Q splits in Q(ζ_{r^s},2^{1/r^s}) then the repeated owner p also splits there: otherwise p alone supplies a lowest index valuation <s, impossible by (5). Thus if the owner fails splitting at such a level, at least one exact-once companion must fail too. If the owner's index has minimum valuation among all factors, a companion has the same valuation. If all ordinary companions have indices divisible by r^h, the repeated owner has exact v_r(t_p)=h−1 by d≤h and (5), and
\[
e\frac{t_p}{r^{h-1}}\equiv\frac{B}{2F} f\pmod r,
\quad p\ge Cr^h+1.
\tag{7}
\]
In particular the owner splits in the r^{h−1} Kummer field but not the r^h field.

At a Wieferich rank r (h≥2), if the repeated owner index t_p is not divisible by r and exactly k other actual factors q_1,…,q_k have indices not divisible by r, then k≥1, they are exact-once, and
\[
e t_p+\sum_{j=1}^k t_{q_j}\equiv0\pmod r.
\tag{8}
\]
All indices and e are positive, so the sum is at least r. Consequently
\[
\max_j q_j\ge1+\frac{Cr}{k}(r-e t_p)
\tag{9}
\]
whenever r−e t_p>0. In particular with e fixed and t_p=o(r), one has a companion in this nonsplitting class of size ≥(C/k−o(1)/k)r². If k=1 the coefficient is C, independently of whether any other ordinary factors are huge and independently of the total ordinary residual mass. No conclusion that k is bounded is made.

## 3. Exact recurrence along a hypothetical Wieferich branch

Suppose r itself is a native prime of a preceding actual row 2^{P_0 u}+1, with prime u and fixed dyadic P_0, n_0=P_0u, ord_r(2)=2n_0. Thus r−1=2n_0 T for T≥1, r>2n_0; h=v_r(2^{r−1}−1)=v_r(2^{n_0}+1) by LTE. Writing A_0=(2^{n_0}+1)/r^h, expansion of (-1+r^h A_0)^{2T} modulo r^{h+1} gives
\[
f\equiv -2T A_0\equiv A_0/n_0\pmod r.
\tag{10}
\]
If the preceding normalized row M_{P_0,u}=r^h Q_0 was an actual singleton with repeated prime r, then A_0=F_0Q_0 with F_0=2^{P_0}+1. In every descendant dyadic color P at rank r, (4)–(6) therefore have the explicit first nonzero digit
\[
\frac{B F_0 Q_0}{2F P_0u}\pmod r.
\tag{11}
\]
In particular (7) gives the exact normalized owner-index residue when the descendant ordinary companions all split at level r^h. This is an arithmetic recurrence connecting the preceding actual cofactor and descendant actual factor indices; it does not assume knowledge of any unobserved Fermat quotient.

If h≥2 and a descendant row has an actual singleton W owner p, either its residual index has v_r(t_p)≥h−1, hence p≥Cr^h+1 (quadratic or larger growth along the branch), or at least one exact-once companion fails the r^{h−1} Kummer splitting criterion. This follows from the first consequence in §2 with s=h−1; it applies even when some indices have smaller valuations. Such companions across distinct fixed colors have different native orders and are distinct primes. It does not guarantee an all-quadratically-growing branch: ordinary nonsplitting factors are an unrestricted alternative. The recurrence and dichotomy do not contradict a valuation-two singleton and do not solve fixed-shift squarefree infinitude.
