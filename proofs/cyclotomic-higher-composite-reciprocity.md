# Higher native-level and composite-cyclotomic reciprocity for shifted powers

*AI-assisted partial result, 23 December 2026. This is an exact unconditional reciprocity identity and an implication from the exceptional hypothesis of eventual power-freeness. It does not settle fixed-shift squarefree infinitude or eventual-bad coverage.*

This extends the [prime-power cyclotomic reciprocity identity](cyclotomic-shift-prime-power-reciprocity.md) in two ways: the cyclotomic order may have arbitrary prime-to-auxiliary-prime part, and the auxiliary prime need not be ordinary for the base. A larger residue symbol at a Wieferich auxiliary prime compensates for the vanished first Fermat quotient.

Fix an integer base \(b\ge2\), a nonzero integer \(c\) coprime to \(b\), and \(n\ge1\), and write \(x=b^n\). Let \(\ell\ge3\) be an odd prime with \(\ell\nmid b\), and put
\[
 h=v_\ell(b^{\ell-1}-1)\ge1,\qquad s\ge h,\qquad
 L=\ell^s,\quad P=\ell^h,\quad M=Lm,
\]
where \(m\ge1\) is odd and \((m,\ell)=1\). Set
\[
 F=\Phi_{2M}(x,c),\qquad G(X,Y)=\Phi_{2m}(X,Y),
 \qquad f(T)=G(x,cT).
\]
Here the notation is the homogeneous cyclotomic polynomial, \(\Phi_d(X,Y)=Y^{\varphi(d)}\Phi_d(X/Y)\). Thus \(F>0\) is the product of \(x+c\zeta\) over primitive \(M\)-th roots \(\zeta\); it is a nonzero integer, since \(M>1\) is odd and every primitive root is nonreal.

For each rational prime \(q\mid b\) define
\[
 d_q=\operatorname{ord}_{L}(q),\qquad
 B_s=\sum_{q\mid b} v_q(b)\,\frac{\varphi(L)}{d_q}\,
                       \frac{q^{d_q}-1}{L}\in\mathbb Z .
\]
In particular every summand is an integer. The number \(B_s\) satisfies
\[
 B_s\equiv \ell^{-1}\log(b^{\ell-1})\pmod{\ell^s},\qquad
 v_\ell(B_s)=h-1,                                              \tag{1}
\]
where the logarithm in (1) is the \(\ell\)-adic one.

For each prime \(p\ne\ell\) dividing \(F\), put \(z_p=-x/c\) in \(\mathbb F_p^\times\). Necessarily \(p\nmid bc\), \(p\equiv1\pmod L\), and \(z_p\) has exact order \(M/p^{v_p(M)}\), including the possibility of a ramified prime \(p\mid m\). Hence \(z_p^{M/P}\) has exact order \(P\). Define the unique \(k_p\in\mathbb Z/P\mathbb Z\) by
\[
 b^{(p-1)/P}=(z_p^{M/P})^{k_p}\pmod p.
\]
Write \(f_j\in\mathbb Z\) for the coefficient of \((T-1)^j\) in \(f(T)\), so \(f_0=G(x,c)\), \(f_1=cG_Y(x,c)\), and \(f_2=f''(1)/2\).

Define a rational residue \(\mathcal R\in\mathbb F_\ell\) by
\[
 \mathcal R=
 \begin{cases}
 \displaystyle\varphi(m)-\frac{f_1}{f_0}
     =\frac{xG_X(x,c)}{G(x,c)},&\ell\nmid f_0,\\[6pt]
 \displaystyle\varphi(m)-\frac12-\frac{f_2}{f_1},
     &\ell\mid f_0,\quad(\ell,s)\ne(3,1),\\[6pt]
 \displaystyle\varphi(m)-\frac12-\frac{f_2}{f_1}
                   +\frac{f_0}{3 f_1},
     &\ell=3,\ s=1,\ 3\mid f_0 .
 \end{cases}                                                   \tag{2}
\]
In the singular branch \(f_1\) is an \(\ell\)-adic unit, as proved below; the last expression means \((f_0/3)/f_1\), with the division performed before reduction.

**Theorem (exact higher/composite cyclotomic reciprocity).**
\[
 \boxed{\displaystyle
    m\sum_{\substack{p\mid F\\p\ne\ell}}v_p(F)\,k_p
        \equiv B_s\,\mathcal R\pmod {P}.}                        \tag{3}
\]
The product \(B_s\mathcal R\bmod P\) is well-defined for any integer representative of \(\mathcal R\bmod\ell\), by (1). In particular whenever \(\mathcal R\ne0\), the right side is nonzero with exact \(\ell\)-adic valuation \(h-1\).

## 1. Local conductor and the combined base contribution

For each \(q\mid b\), let \(d'_q=\operatorname{ord}_\ell(q)\) and \(h_q=v_\ell(q^{d'_q}-1)\ge1\). By LTE,
\[
 d_q=d'_q\ell^{\max(0,s-h_q)},\qquad
 v_\ell(q^{d_q}-1)=\max(s,h_q)\ge s .
\]
Use the \(\ell\)-adic logarithm on units (zero on the Teichmüller part). The number \(u=d_q\log q\) has valuation \(\max(s,h_q)\). Since \(\ell\) is odd, \(\exp(u)-1-u\) has valuation at least \(2v_\ell(u)\). Consequently
\[
 \frac{\varphi(L)}{d_q}\frac{q^{d_q}-1}{L}
  \equiv
 \frac{\varphi(L)}{d_q}\frac{d_q\log q}{L}
  =\frac{\ell-1}{\ell}\log q\pmod{\ell^s}.
\]
The error valuation is at least \(v_\ell(\varphi(L)/d_q)-s+2\max(s,h_q)\ge s\). Summing with multiplicities proves the congruence in (1), and the valuation of the right side is \(h-1<s\).

Let \(K_0=\mathbb Q(\xi)\), with \(\xi\) primitive of order \(L\), and \(\eta=\xi^{L/P}\) of order \(P\). Its unique local completion at \(\ell\) is \(L_s=\mathbb Q_\ell(\xi)\), and \(\pi=\xi-1\) is a uniformizer of \(L_s\). Use the norm-residue symbol with convention arithmetic Frobenius:
\[
 (a,b')_{v,P}=\operatorname{Art}_v(b')\big(a^{1/P}\big)/a^{1/P}.
\]
For residue characteristic prime to \(P\), the tame formula is
\[
 (a,b')_{v,P}=\left((-1)^{v(a)v(b')}
                      a^{v(b')}(b')^{-v(a)}
                    \bmod v\right)^{(N v-1)/P},
\]
with the residue lifted to \(\mu_P\).

At the \(\ell\)-adic place, the character \(\chi_s(t)=(b,t)_{\ell,P}\) takes values in \(\mu_\ell\) and is trivial on \(1+\pi^2\mathcal O_{L_s}\). Indeed write \(b=\omega\langle b\rangle\) with \(\omega\) its Teichmüller unit. Then
\[
 \beta=\omega\exp\bigl(\ell^{1-h}\log\langle b\rangle\bigr)
       \in\mathbb Q_\ell^\times,\qquad
 \beta^{\ell^{h-1}}=b ,
\]
where \(\omega^{\ell^{h-1}}=\omega\) and the divided logarithm has valuation one. Thus one can take \(b^{1/P}=\beta^{1/\ell}\), and the \(P\)-symbol character is exactly the ordinary \(\ell\)-symbol character for \(\beta\), valued in \(\mu_\ell\).

For completeness its conductor exponent is exactly two. At level \(s=1\), take \(\gamma^\ell=\beta/\omega\), an Eisenstein equation in \(\gamma-1\), since \(v_\ell(\beta/\omega-1)=1\). The compositum \(\mathbb Q_\ell(\zeta_\ell,\gamma)\) is totally ramified of degree \(\ell(\ell-1)\): its degree is the product (the coprime degrees are \(\ell\) and \(\ell-1\)), and its ramification degree is divisible by both. The normalized valuations of \(\gamma-1,\zeta_\ell-1\) are \(\ell-1,\ell\). Their ratio \(w=(\zeta_\ell-1)/(\gamma-1)\) is a uniformizer. Each nonidentity automorphism over \(\mathbb Q_\ell(\zeta_\ell)\) sends \(\gamma\) to \(\zeta_\ell^a\gamma\), \(1\le a<\ell\), and
\[
 \sigma(w)-w=
 \frac{-(\zeta_\ell-1)(\zeta_\ell^a-1)\gamma}
             {(\gamma-1)(\zeta_\ell^a\gamma-1)}
\]
has valuation two. Thus the cyclic order-\(\ell\) extension has unique ramification jump one and conductor two. For \(s>1\), the cyclotomic extension \(L_s/L_1\) has first lower break at least \(\ell-1\) (each nonidentity motion of \(\xi-1\) has valuation at least \(\ell\)), so its Herbrand function and inverse equal the identity through two. The standard norm-filtration theorem gives \(N_{L_s/L_1}(U_2(L_s))\subset U_2(L_1)\). By norm compatibility of local reciprocity, the character at \(L_s\) is trivial on \(U_2\). This remains valid at the first-break boundary \(\ell=3\).

Apply global reciprocity in \(K_0\) to \((b,\xi)_P\). The only nontrivial places away from \(\ell\) lie over rational primes \(q\mid b\); since these are unramified with residue degree \(d_q\), the combined tame exponent in the generator \(\eta\) is \(-B_s\). It follows that
\[
 \chi_s(\xi)=\eta^{B_s}.                                      \tag{4}
\]
In particular the character is nontrivial on \(U_1\) by (1), proving conductor exactly two at every level.

Naturality under \(\operatorname{Gal}(L_s/\mathbb Q_\ell)\) gives \(\chi_s(t)=1\) for any \(t\in\mathbb Q_\ell^\times\). Indeed its value lies in \(\mu_\ell\), and is fixed by the full Galois group (which acts nontrivially on every nonidentity element, e.g. by inversion). Equations (1) and (4) then imply
\[
 \chi_s(1+a\pi)=\eta^{B_s\bar a}\quad(a\in\mathbb Z_\ell),
 \qquad
 \chi_s(\pi)=\eta^{B_s/2}.                                   \tag{5}
\]
The first identity uses \(1+a\pi\equiv\xi^{\bar a}\pmod{\pi^2}\), for any integer representative \(\bar a\) modulo \(\ell\). For the second, the automorphism \(\sigma_2(\xi)=\xi^2\) gives \(\sigma_2(\pi)=2\pi(1+\pi/2)\). Its character transforms by squaring because \(b\) is rational; the scalar \(2\) has trivial character, so \(\chi_s(\pi)^2=\chi_s(\pi)\eta^{B_s/2}\). In exponents \(1/2\) means inverse of two modulo \(P\).

## 2. Composite norm and all tame prime factors

Take \(K=\mathbb Q(\zeta_M)\). Since \((L,m)=1\), write \(\zeta_M=\xi\vartheta\) with \(\xi\) primitive of order \(L\), \(\vartheta\) primitive of order \(m\), and both powers of \(\zeta_M\). For \(m=1\) use \(\vartheta=1\). The norm from \(K\) to \(K_0\) satisfies
\[
 \operatorname N_{K/K_0}(x+c\zeta_M)
    =\prod_{\vartheta'\ {\rm primitive\ }m}(x+c\xi\vartheta')
    =G(x,c\xi)=f(\xi).
\]
Thus the product of local \(P\)-symbols above each place of \(K_0\) equals the corresponding symbol \((b,f(\xi))_P\), by local norm compatibility.

First consider a prime \(p\ne\ell\) dividing \(F=\operatorname N_{K/\mathbb Q}(x+c\zeta_M)\). If \(p\mid b\) or \(p\mid c\), reduction modulo \(p\) makes the norm a unit since the other of \(x,c\) is a unit. So \(p\nmid bc\). The reduction of \(\zeta_M\) at a prime above \(p\) has exact order \(M'=M/p^{v_p(M)}\), the prime-to-\(p\) part of its order. For a prime over \(p\) to divide \(x+c\zeta_M\), this reduction must equal \(z_p=-x/c\), an element of \(\mathbb F_p^\times\). Hence \(M'\mid p-1\), including \(L\mid p-1\). There is exactly one prime above \(p\) that divides \(x+c\zeta_M\): the prime-to-\(p\) cyclotomic subfield splits completely, and that prescribed primitive residue root selects one prime in it, above which the remaining \(p\)-power cyclotomic extension is totally ramified. The residue degree is one and the valuation at this prime is \(v_p(F)\) by the norm formula. This includes the unramified case \(p\nmid M\), with trivial remaining extension. The case \(p=2\) cannot occur, since \(M'\ge L>1\) and \(L\nmid 2-1\).

The global symbol contribution there is \((\zeta_M^{M/P})^{v_p(F)k_p}=\eta^{m v_p(F)k_p}\), because \(\zeta_M^{M/P}=\xi^{mL/P}=\eta^m\). The element \(z_p^{M/P}\) has order \(P\): the removed prime-power part \(p^{v_p(M)}\) is prime to \(P\), and \(M'\) has \(\ell\)-part \(L\). Hence \(k_p\) is well-defined, as claimed.

At rational primes \(q\mid b\), use the norm to \(K_0\). The reduction of \(f(\xi)\) is \((c\xi)^{\varphi(m)}\), since \(x=b^n\) is zero there and the product of primitive \(m\)-th roots is one for odd \(m\). This also holds for \(m=1\). The rational scalar \(c\) contributes no combined symbol at all primes above \(q\): it is coprime to \(q\), and the product of the symbols \((b,c)_P\) above this fixed rational prime is invariant under the full Galois group, since both arguments are rational and the primes are permuted. The invariant subgroup of the odd-order roots \(\mu_P\) is trivial. Thus the combined exponent at these primes equals \(-\varphi(m)B_s\). At every other finite place away from \(\ell\) both arguments are units unless that place divides \(x+c\zeta_M\), already counted. The infinite places are complex, with trivial symbols.

## 3. Local derivative at the auxiliary prime

If \(f_0=G(x,c)\) is a unit at \(\ell\), then \(f(\xi)/f_0=1+(f_1/f_0)\pi+O(\pi^2)\), so the combined \(\ell\)-adic exponent is \(B_s f_1/f_0\) by (5).

If \(f_0\equiv0\pmod\ell\), then \(c\) is an \(\ell\)-adic unit (otherwise \(G(x,c)\equiv x^{\varphi(m)}\ne0\)). Reduction of \(z=-x/c\) is a primitive \(m\)-th root, since \(\ell\nmid m\). The \(m\)-th roots of unity are separable modulo \(\ell\), so \(f(T)\) has a simple root at \(T=1\) modulo \(\ell\) and \(f_1\) is a unit. Now
\[
 f(\xi)=f_1\pi\left(1+\frac{f_2}{f_1}\pi
                      +\frac{f_0}{f_1\pi}+O(\pi^2)\right).
\]
If \(\varphi(L)\ge4\), the third term inside the parentheses has valuation at least \(\varphi(L)-1\ge3\). Equations (5) give the exponent \(B_s(1/2+f_2/f_1)\). The only remaining case is \((\ell,s)=(3,1)\). There \(\pi^2+3\pi+3=0\) gives
\[
 \frac{f_0}{f_1\pi}=-\frac{f_0/3}{f_1}\pi-\frac{f_0}{f_1}
       \equiv-\frac{f_0/3}{f_1}\pi\pmod{\pi^2},
\]
so the exponent is \(B_s(1/2+f_2/f_1-(f_0/3)/f_1)\). Multiplying the local symbols, whose product is one, proves (2)–(3). Euler's homogeneous identity gives the equivalent logarithmic derivative in the first branch.

This proof used only standard tame norm-residue symbols, global and local reciprocity, and the norm-filtration and ramification properties in local class-field theory (e.g. Serre, *Local Fields*, Chapters IV–V and XIII–XV). Local conductor calculations and all cyclotomic specializations are explicit.

## 4. Nonvanishing families of composite orders and actual fixed-power-shift contacts

For \(m=1\), (2) gives \(x/(x+c)\) or \(1/2\); these are nonzero except the possible correction at \((\ell,s)=(3,1)\), \(3\mid x+c\). In particular for every fixed auxiliary prime, ordinary or not, all sufficiently large \(s\) have \(\mathcal R\ne0\).

Here are three elementary nonvanishing conditions for fixed \(m>1\). Assume \(\ell\nmid\varphi(m)\).

- If every prime \(q\mid m\) satisfies \(q\equiv1\pmod{\ell-1}\), then \(m>\ell-1\) (because \(\ell\nmid m\)), and \(G(x,c)\) is a unit. For \(x+c\not\equiv0\pmod\ell\), each divisor \(d\mid m\) is \(1\bmod\ell-1\). The identity
\[
 G(x,c)=\prod_{d\mid m}(x^d+c^d)^{\mu(m/d)}
\]
gives \(\mathcal R=\sum_{d\mid m}\mu(m/d)d\,x^d/(x^d+c^d)=\varphi(m)x/(x+c)\bmod\ell\), which is nonzero. When \(x+c\equiv0\), the next condition applies.
- If \(x\equiv\pm c\pmod\ell\), then \(c\) is a unit (as \(x\) is), and \(z=-x/c\) equals \(\pm1\), so is not primitive of odd order \(m>1\). Thus \(G(x,c)\) is a unit. Its homogeneous reciprocal symmetry gives \(\mathcal R=\varphi(m)/2\) at \(x=c\) directly. At \(x=-c\) use that \(\varphi(m)\) is even, \(G_X(-c,c)=-G_Y(-c,c)\), and Euler's identity to get the same derivative ratio.
- If \(\ell\mid c\), then \(G(x,c)\equiv x^{\varphi(m)}\), \(cG_Y(x,c)\equiv0\), and \(\mathcal R=\varphi(m)\).

All these values are nonzero. For example every odd \(m>1\) supported on primes \(q\equiv1\bmod\ell-1,\ q\not\equiv0,1\bmod\ell\) is included. For appropriate \(x\equiv\pm c\) or \(\ell\mid c\), the \(q\equiv1\bmod\ell-1\) restriction is unnecessary.

**Actual support corollary.** Suppose that \(\mathcal R\ne0\), and write \(T=m\ell^{h-1}\) (a fixed odd integer independent of the variable \(s\)). Then some \(p\mid F,\ p\ne\ell\), satisfies
\[
 v_\ell\big((p-1)/\operatorname{ord}_p(b)\big)
          +v_\ell(v_p(F))<h,\qquad
 \operatorname{ord}_p(b)\text{ divisible by }\ell^{s-h+1},
 \qquad -c^T\in\langle b\bmod p\rangle.                         \tag{6}
\]
To see this, one term in (3) must be nonzero modulo \(P\). In a cyclic residue group write \(b=g^a\), \(z_p^{M/P}=g^{(p-1)u/P}\) with \(\ell\nmid u\). Then \(k_p\equiv a/u\bmod P\), so the exact \(\ell\)-valuation of the residual index is \(v_\ell(k_p)\) when \(v_\ell(k_p)<h\). The selected term implies the first inequality in (6); \(L\mid p-1\) gives the second. As \(z_p^T\) has exact order \(\ell^{s-h+1}\), it lies in the subgroup generated by \(b\), and \((-c)^T=x^T/z_p^T\) lies there as well. Since \(T\) is odd, this is support for the fixed shift \(c^T\). If \(h=1\) and \(m=1\) this recovers full rank support for \(c\) itself. If \(h>1\), no implication of support for \(c\) itself is drawn merely from (6).

For fixed \(n,m,\ell\), the witness primes in varying \(s\) are distinct, since \(v_\ell(\operatorname{ord}(z_p))=s\). Even with arbitrary odd \(m\), all sufficiently large \(s\) exclude primes dividing \(m\), since \(p\mid m\) would need \(\ell^s\mid p-1\). Likewise all fixed primes of bounded size are excluded for large \(s\).

## 5. Consequence of an eventual fixed-power-free progression

Fix \(e\ge2\) and a progression \(j\equiv r\bmod H\) with \(\ell\nmid H\). Retain fixed \(b,c,m,\ell,T\), and choose a positive seed \(n\) with \(nT\equiv r\bmod H\) (this requires \(\gcd(T,H)\mid r\)). Suppose \(b^j+c^T\) is \(e\)-power-free throughout all sufficiently large positive indices of this progression.

For every sufficiently large \(s\) with \(\mathcal R\ne0\), a prime \(p\) as in (6) satisfies
\[
 1\le v_p(F)<\min\{e,h_p\},\qquad
 d_p=\operatorname{ord}_p(b),\quad h_p=v_p(b^{d_p}-1).             \tag{7}
\]
In particular \(p\) is a base-\(b\) Wieferich prime (since \(h_p\ge2\)). For squares it has exact valuation one in this cyclotomic factor. The primes from the increasing \(s\)'s are distinct with unbounded \(\ell\)-primary part in their tame order.

Indeed for large \(s\), \(p\) is unramified in the cyclotomic field and \(p\nmid TH\). At the unique degree-one place over \(p\) dividing the norm, the lift \(\widetilde z_p\) of \(z_p\) is its unique Teichmüller lift of order \(M\). The congruence
\[
 x+c\widetilde z_p\equiv0\pmod {p^{v_p(F)}}
\]
implies \(b^{nT}+c^T\widetilde z_p^T\equiv0\bmod p^{v_p(F)}\) by raising the relation to the odd exponent \(T\). The subgroup generated by \(b\) modulo \(p^{h_p}\) is exactly the Teichmüller lift of its subgroup modulo \(p\): \(b^{d_p}\equiv1\bmod p^{h_p}\) and the reduction has order \(d_p\). It therefore contains \(\widetilde z_p^T\), whose order is \(\ell^{s-h+1}\). The exponent \(a\) modulo \(d_p\) representing this element is divisible by \(d_p/\ell^{s-h+1}\), hence by \(\gcd(d_p,H)\). CRT chooses \(j\equiv nT-a\bmod d_p,\ j\equiv r\bmod H\). Under the assumption \(v_p(F)\ge\min(e,h_p)\), this gives \(b^j+c^T\equiv0\bmod p^{\min(e,h_p)}\) (choose a positive representative). If \(e>h_p\), powers of \(b^{\operatorname{lcm}(d_p,H)}\) traverse the full principal kernel \(1+p^{h_p}\mathbb Z/p^e\mathbb Z\), by LTE and \(p\nmid H\), so the exponent can be adjusted to a depth-\(e\) contact while preserving the progression. If \(e\le h_p\) that contact already exists. Such a residue class yields infinitely many violating \(j\), a contradiction, proving (7).

In the special case \(c=\pm1\), \(c^T=c\), but the eventual-free hypothesis already fails whenever the exhibited regular contact is compatible with the progression. Indeed, at a selected prime for sufficiently large \(s\), the order of \(b^n\) is \(M\) or \(2M\), and the same LTE calculation gives \(v_p(F)\ge h_p\). Thus (7) is a direct contradiction to eventual power-freeness there, not a substantive new conditional Wieferich-pool count. In general \(c^T\) differs from \(c\), and must be viewed as a separate fixed shift. Nothing here bounds the unrestricted ordinary-square tail or rules out an eventually nonsquarefree (eventual-bad) shift.

### A single fixed-target hypothesis across all divisor layers

Fix an odd \(D\) coprime to \(\ell\), and put \(T_0=D\ell^{h-1}\), \(C=c^{T_0}\). Fix \(e\ge2\) and a progression \(j\equiv r\bmod H\), \(\ell\nmid H\), and choose \(n\) with \(nT_0\equiv r\bmod H\). Assume the local factor \(\mathcal R\) is nonzero modulo \(\ell\) for every \(m\mid D\) at all sufficiently large \(s\). For example, \(\ell\nmid\varphi(D)\) and \(x\equiv c\bmod\ell\) suffice: the derivative factor is \(\varphi(m)/2\) for \(m>1\), and \(1/2\) for \(m=1\).

For each sufficiently large \(s\) and \(m\mid D\), (3) selects a prime as above with \(v_\ell((p-1)/d_p)+v_\ell(v_p(F))<h\), \(d_p=\operatorname{ord}_p b\). Take \(s\) large enough that \(\ell^s>\max(D,H)\). Then \(p\nmid DH\), and \(\operatorname{ord}_p z_p=\ell^s m\) exactly. The element \(z_p^{T_0}\) has exact order \(\ell^{s-h+1}\), which divides \(d_p\) by the residual-index bound. It therefore belongs to \(\langle b\rangle\), with discrete logarithm divisible by \(d_p/\ell^{s-h+1}\). As \(\ell\nmid H\), the latter is divisible by \(\gcd(d_p,H)\). Using \(T_0\) odd and \(z_p^{T_0}=b^{nT_0}/(-C)\), this is a regular contact of the *same* fixed shift \(C\) compatible with the progression.

To verify its lift depth, note that \(p\nmid 2\ell^s m\) and every other factor of \(x^{\ell^s m}+c^{\ell^s m}\) besides \(F\) is a \(p\)-adic unit, by the exact order of \(z_p\). Consequently \(a_p=v_p(F)=v_p(z_p^{\ell^s m}-1)\). The exponents \(T_0\ell^{s-h+1}=\ell^s D\) and \(\ell^s m\) differ by the factor \(D/m\), coprime to \(p\). LTE gives
\[
v_p\big((z_p^{T_0})^{\ell^{s-h+1}}-1\big)=a_p.
\]
If \(a_p\ge\min(e,h_p)\), the Teichmüller subgroup argument of Section 5 gives the compatible contact modulo \(p^{\min(e,h_p)}\). When \(e>h_p\), powers of \(b^{\operatorname{lcm}(d_p,H)}\) fill every further lift, since \(p\nmid H\). This contradicts eventual \(e\)-power-freeness on the progression. Hence \(1\le a_p<\min(e,h_p)\), making \(p\) Wieferich for base \(b\).

For fixed \(x,c\), a prime cannot have two different exact orders for \(z_p\). The single fixed-target eventual-free hypothesis for \(C\) thus forces \(\tau(D)\) distinct Wieferich primes per sufficiently large \(s\), distinct across all pairs \((s,m)\), without separately assuming eventual power-freeness of the shifts \(c^{m\ell^{h-1}}\).

### Many auxiliaries and a fixed perfect-power target

For \(c\ne\pm1\), fix an odd \(D\), \(C=c^D\), and choose \(n\) so that \(x=b^n>|c|\) and \(nD\equiv r\bmod H\). Let \(\mathcal U\) be the ordinary auxiliary primes for base \(b\), omitting a finite exceptional set depending on \(b,c,D,n,H\). For every \(m\mid D\), \(G(x,c)\) and \(xG_X(x,c)\) are nonzero: pair each nonreal root of unity with its conjugate, obtaining real factors \((x-c\zeta)(x-c\bar\zeta)>0\) with strictly positive derivative for \(x>|c|\); the only real linear factor, for \(m=1\), is \(x+c>0\), also strictly increasing. Thus \(xG_X/G\) is a unit modulo all sufficiently large \(\ell\), simultaneously for every \(m\mid D\). Omit all \(\ell\le\max(D,H)\) and take \(h=1\), \(T_0=D\).

For every \(\ell\in\mathcal U\), \(s\ge1\), and \(m\mid D\), the preceding result under eventual \(e\)-power-freeness of \(C\) on the progression gives a Wieferich prime \(p\) with \(\operatorname{ord}_p(-x/c)=\ell^s m\). The order has exactly one prime factor outside \(D\), uniquely identifying the triple \((\ell,s,m)\); hence all these primes are distinct. Writing
\[
U(X)=\#\{(\ell,s):\ell\in\mathcal U,\ s\ge1,\ \ell^s\le X\}
\]
and using \(p\le|F|\le(x+|c|)^{\ell^s\varphi(m)}\), we obtain the structured lower bound
\[
\#\{p\le Y:p\text{ Wieferich for base }b\}
\ \ge\ \sum_{m\mid D}U\!\left(\frac{\log Y}{\varphi(m)\log(x+|c|)}\right).
\]
No assumption on the density of ordinary auxiliary primes is needed for this inequality. If they have positive relative prime density \(\delta\), the prime number theorem and the negligible contribution of higher prime powers make its right side asymptotic to
\[
\frac{\delta\sum_{m\mid D}1/\varphi(m)}{\log(x+|c|)}\frac{\log Y}{\log\log Y}.
\]
This counts a structured subset with specified exact orders; it need not improve existing unrestricted Wieferich-prime counts. Both extensions are conditional on eventual power-freeness, not eventual nonsquarefreeness. They give no fixed-shift squarefree-infinitude conclusion.

## 6. Finite verification

The [standalone exact BigInt checker](../code/cyclotomic-higher-composite-reciprocity-check.cjs) verified 1,326 factorized identities, including 618 composite-order examples, 87 examples with native depth \(h>1\), seven examples combining both, and 23 ramified prime-factor terms. A total of 2,930 prime-factor terms (excluding the auxiliary prime) were tested, of which 2,426 gave nonzero summands. All accepted factorization primes were below \(2^{64}\) and independently verified by the deterministic Miller–Rabin basis for this range; larger candidate examples were skipped. For the actual base-two Wieferich auxiliary primes 1093 and 3511 (both of native depth two), the checker also verified the coefficients \(B_s\bmod\ell^2\) at \(s=2,3,4\), obtaining respectively 532291 and 179061 at each level. This last check concerns the exact base coefficients, not a factorization of the enormous cyclotomic values at those auxiliaries. None of the finite checks is used in the proof.
