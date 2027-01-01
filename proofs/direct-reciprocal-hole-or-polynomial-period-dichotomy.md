# Direct fixed reciprocal bank or polynomial-period source incidence

1 January 2027. This combines the [polynomial period method](polynomial-prime-seed-period-exact-hole-baseline.md) with a direct fixed-shift reciprocity alternative. No large residual auxiliary order is needed. The price is a precisely quantified deficit alternative: any substantial failure of the polynomial-period conclusion already forces a large bank of unbounded-contact primes in the two fixed reciprocal families, not a bank in varying derived shifts. No assertion that the deficit occurs is made.

Let \(a\ge2, |c|>1\) be coprime multiplicatively independent integers with signed \(c\). Let \(J(X)\) count distinct odd primes \(q\le X\) that are unbounded contact primes of at least one of the two FIXED families \(a^n+c,\ c^u+a\). Here unbounded means a tame contact can lift to every finite prime depth, with infinitely many positive integer exponents at every depth. For negative \(c\) the reciprocal base is the signed integer, as in the previous color classification.

Fix \(0<\delta<\kappa<1/2\), and set
\[
    T=\lfloor L^\delta\rfloor,\quad Y=\lfloor\exp(L^\kappa)\rfloor,\quad
    \tau=K/\sqrt{\log L}.
\]
Choose \(K\) sufficiently large (depending on \(a,c\)), so the single-system quantitative gcd theorem leaves at most \(L^{1/2}\) exceptional exponents \(N\) with
\(\log\gcd(a^N-1,|c|^{2N}-1)\ge\tau N\). Discard auxiliaries \(\ell\in[L,4L]\) occurring in any such \(N=\ell e,\ 1\le e\le T\); each \(N\) contains at most one such auxiliary, so the discarded count is also at most \(L^{1/2}\). Keep every other auxiliary that is ordinary to \(a\), with no condition on its residual order modulo the lcm of small periods.

For each retained auxiliary define \(D_\ell\) to be the number of prime seeds \(n\in(Y/2,Y]\) without any actual prime \(q\ne\ell\) dividing \(\Phi_{2\ell}(a^n,c)\) with exact \(v_\ell(q-1)=1\), nonzero weighted summand in the elementary norm congruence, and normalized period \(e=\operatorname{ord}_q(a)/\ell^b>T\) (where \(b=0,1\)). Then for every fixed \(\eta>0\), an auxiliary with \(D_\ell\ge\eta Y/\log Y\) supplies
\[
 \gg_{a,c,\eta} L\frac{(\log L)^{3/2}}{\log\log\log L}
\]
distinct actual fixed joint unbounded-contact primes \(q\) satisfying \(\log q\le4\tau L T\). These primes are different for different deficit auxiliaries. Consequently if \(\gg L/\log L\) auxiliaries have this deficit at a scale \(L\), then
\[
     J(\exp(4L^{1+\delta}))\gg_{a,c,\eta}
        \frac{L^2\sqrt{\log L}}{\log\log\log L}.
\]
In particular a joint bank with \(J(\exp(4L^{1+\delta}))=o(L^2\sqrt{\log L}/\log\log\log L)\) forces all but \(o(L/\log L)\) ordinary auxiliaries to have a vanishing relative deficit (in the usual sense that for every fixed \(\eta>0\) the auxiliaries exceeding it are negligible). The positive-density supply condition from the base-2 ordinary theorem ensures this is a positive-density axis when \(a=2\).

## 1. The exact hole obstruction

At any retained auxiliary all small-period sources of either type \(e\le T\) divide \(\gcd(a^{\ell e}-1,|c|^{2\ell e}-1)\) by their exact ratio order. The inventory \(B_{\ell,e}\) is at most \(\tau\ell e/\log(\ell+1)\), and \(q\ge\ell e+1\). Use the earlier LTE baseline on its compatible residue class modulo \(e\). This time ignore all holes in the baseline, but count their prime hits separately; the baseline is thus periodic modulo \(H=\operatorname{lcm}(1,\ldots,T)\), not \(\ell H\). For a selected source (\(b=1\)), the only possible hole is the true original tame phase modulo \(\ell e\), characterized by \(a^n=-c\bmod q\); the other source type has no hole. The only other discrepancy is the wild-depth exception modulo \(qe\).

The prime-weighted wild-only error stays \(o(Y/\log Y)\), uniformly in all retained auxiliaries, by the preceding polynomial period proof: the \(qe\le\sqrt Y\) classes contribute at most
\[
 O\left(\frac{Y}{\log Y}\frac{\tau}{\log L}\sum_{e\le T}\frac1{\varphi(e)}\right)
   =O\left(\frac{Y}{\log Y}\tau\delta\right),
\]
and larger classes and nonreduced classes cost \(O(LT^2(1+\sqrt Y))=o(Y/\log Y)\). In particular this proof uses only the fact \(q-1\ge\ell e\), and does not need the auxiliary's residual exponential order.

The earlier affine constant-matching bound applies on each progression modulo \(H\), since \(T<L\) ensures \(\ell\nmid H\) and the ordinary auxiliary gives nonzero affine coefficient \(\beta_\ell(a)H\). Splitting into blocks of length at most \(\ell\) progression indices costs at most
\[
 (H+Y/\ell)(2+\sqrt{2\ell})=o(Y/\log Y),
\]
because \(\delta<\kappa<1/2\), \(H\le T^T\), and \(\log Y=L^\kappa+o(1)\). Thus apart from these two uniformly negligible errors, any prime seed with no nonzero high-period source must occur in at least one low-period hole: otherwise the small-period baseline is exact, higher residue-depth sources contribute zero, and the baseline cannot match the right-hand target.

## 2. Every prime-seed hole lies in a discrete fixed reciprocal bank

Take one such true hole prime \(q\) with the selected \(b=1\), normalized period \(e\le T\), and \(d=\operatorname{ord}_q(a)=\ell e\). At a hole seed \(n\) we have \(a^n=-c\bmod q\). Since \(n>Y/2>4L\) is prime and every prime factor of \(d\) is at most \(4L\), \(n\) is coprime to \(d\). Choose an odd inverse \(u\) of \(n\bmod d\) (if \(d\) is odd adjust parity, otherwise all inverses are odd). Then \(c^u=(-a^n)^u=-a\bmod q\). Thus this same prime is a tame contact in both fixed original and reciprocal families. At an odd prime, the native order formula
\[
 \operatorname{ord}_{q^h}(a)=\operatorname{ord}_q(a)q^{\max(h-v_q(a^{q-1}-1),0)}
\]
and its counterpart for \(c\), together with cyclicity, show the contact lifts without bound for the lower-native-depth base, and for both at equal native depths. Hence \(q\in J\). This is a genuine contact classification even if \(q\)'s norm valuation at another row has no repeated lift.

Moreover \(\ell\) is the unique prime factor of the intrinsic \(d=\ell e\) in the auxiliary range \([L,4L]\). Therefore a hole prime of one auxiliary cannot be a hole prime for another retained auxiliary; this uses \(e\le T<L\), not low source reuse heuristics. Its log height is at most the log gcd bound \(\tau\ell e\le4\tau L T\).

## 3. Quantitative lower bound for the direct hole bank

For each auxiliary let \(\mathcal J_\ell\) be the set of distinct actual low-period selected norm sources whose holes hit at least one prime seed in the interval. (These sources occur as actual norm factors at some seed in the inventory; not every theoretical tame contact is counted.) Their hole classes modulo \(d=\ell e\) are reduced by the preceding argument. The modulus is polynomially small compared with \(Y\), so Brun–Titchmarsh gives at most \(O(Y/((\ell-1)\varphi(e)\log Y))\) prime hits per hole. Summing and using Section 1,
\[
       \frac{D_\ell}{Y/\log Y}\le o(1)+\frac{C}{\ell}
                       \sum_{q\in\mathcal J_\ell}\frac1{\varphi(e_q)}
\]
with an absolute constant \(C\) and uniform \(o(1)\). If \(D_\ell\ge\eta Y/\log Y\), then for large \(L\) the weighted sum is at least \(c_0\eta\ell\) with fixed \(c_0>0\).

Choose \(E_0=c_1\eta \log L/\tau\), with sufficiently small fixed \(c_1>0\). As \(E_0=O_{a,c,\eta}((\log L)^{3/2})\), it is between 2 and \(T\) for large \(L\). The low \(e\le E_0\) part of the weighted sum is at most
\[
  \sum_{e\le E_0}\frac{B_{\ell,e}}{\varphi(e)}
       \ll \frac{\tau\ell}{\log L}\sum_{e\le E_0}\frac e{\varphi(e)}
       \ll \frac{\tau\ell E_0}{\log L}
       \le \frac{c_0\eta\ell}{2}
\]
by the elementary average totient ratio and the choice of \(c_1\). For \(e>E_0\), \(\varphi(e)\gg e/\log\log(3e)\), so each remaining weight is \(O(\log\log(3E_0)/E_0)\). Consequently the number of distinct actual hole primes in the deficit case is
\[
   \#\mathcal J_\ell \gg \eta\ell E_0/\log\log(3E_0)
                  \gg_{a,c,\eta}
                         L(\log L)^{3/2}/\log\log\log L.
\]
All such primes are in the fixed joint bank and have the height bound and auxiliary privacy proved in Section 2. Summing over deficit auxiliaries gives the stated direct bank lower bound. This alternative is conditional on substantial polynomial-period failure; the other alternative is a true high-period source incidence theorem, not an unconditional direct joint-bank lower bound or a squarefree result.