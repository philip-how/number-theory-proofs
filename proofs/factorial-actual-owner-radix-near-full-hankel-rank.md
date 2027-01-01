# Hankel form of the actual owner-radix recurrence theorem

Companion to the [actual owner-radix recurrence theorem](factorial-actual-owner-radix-near-full-recurrence-complexity.md). In its notation, let b_0,...,b_(L−1) be any consecutive ordinary owner-base p digit block of the genuine Q, omitting s low and t high digits. For integer u≥1 with L>u define the (L−u) by (u+1) integer Hankel matrix

    H_(ij)=b_(i+j),  0≤i<L−u,  0≤j≤u.

For every sufficiently large n, if

    (u+s+t+1)(1+log p)^2 ≤ κ_c n/(loglog n)^2,

where κ_c is the constant in that recurrence theorem, then this matrix has full column rank u+1 over Q (equivalently over R). In particular, take s=t=0 and u up to a sufficiently small fixed constant times n/[(1+log p)^2(loglog n)^2]. These are actual global high-rank Hankel matrices, not just absence of a solved recurrence.

Proof: if H is rank deficient, choose a nonzero real dependence Σ_(j=0)^u γ_j b_(i+j)=0 for all its rows. Let k be the largest index with γ_k≠0. If k≥1, solve for b_(i+k). This yields a solved monic recurrence of order k on the initial L−u+k digits, because i goes from 0 through L−u−1. The new omitted counts are s and t+u−k, giving recurrence order plus omitted count exactly s+t+u, in contradiction with the stated bound and the original theorem. If k=0, all initial L−u digits are zero; when L−u≥2 they satisfy the order-one zero recurrence, so the resulting score is s+t+u+1 and again contradicts the theorem. Under the supposed height inequality D/logarithmic comparison from the original proof gives u+s+t+1=o(D), so L−u≥2 eventually and all these recurrences are meaningful. This proves full rank. No claim that any actual owner can be excluded from the high-rank case.
