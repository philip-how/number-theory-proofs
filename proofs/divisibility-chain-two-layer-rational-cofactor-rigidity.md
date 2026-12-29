# Narrow prime corridors force chronological concentration at subpower square-owner heights

AI-assisted partial result, 29 December 2026. A two-column-family determinant gives a rational-function constraint on **actual transferred cofactors**, for prime corridors below the subpower threshold of the [elementary multipoint packing theorem](divisibility-chain-multipoint-square-owner-packing.md). It does not exclude arbitrary isolated square owners.

## 1. Statement

Let \(c\ne0\) be fixed. Let \(F_1<\cdots<F_*=F_N\) be a finite increasing chain of positive integers, each dividing the next. Write
\[
 L=\log F_1,\quad \ell=\log P,\quad K=F_*/F_1,\quad h=L/\ell.
\]
As \(L\to\infty\), assume
\[
 \ell=o(L),\qquad \ell^2/(L\log L)\to\infty,\qquad \log K\le\ell/4.
\]
Let \(w>0\) be any function with \(\log L=o(w)\) and \(w=o(\ell^2/L)\), and put \(W=e^w\). For example \(w=\sqrt{(\ell^2/L)\log L}\) works. Consider all distinct primes \(p\in[P,P+W]\) for which \(p^2\mid F_i+c\) at a physical row of the chain. For all sufficiently large \(L\), each such prime owns at most one row: \(p>|c|\) and the difference of two alleged divisibilities gives \(p^2\mid F_j/F_i-1\), impossible because \(K\le e^{\ell/4}<p^2\).

**Theorem.** Except for \(O(h)\) distinct actual owner primes (and hence at most \(O(h)\) associated rows), all of these primes occur at rows for which \(\log(F_*/F_i)\) lies in a single real interval of length \(O(h(1+w))=o(\ell)\). The interval may depend on the actual corridor and chain, and no particular center is prescribed.

Consequently for factorial rows in a block starting at index \(n_0\), the corridor has at most
\[
 O_c\big(h+1+h(1+w)/\log(n_0+1)\big)
       =o(\ell/\log(n_0+1))
\]
distinct owner rows; for dyadic rows the corresponding bound is \(O_c(h+1+h(1+w))=o(\ell)\). These are nontrivial proportions of blocks whose logarithmic parent span is comparable to \(\ell\). They constrain multiple actual owner rows in one prime corridor, not the total number of scattered owner rows.

## 2. Integer determinant and two Taylor layers

Write \(P_0=\lfloor P\rfloor\), \(t=p-P_0\) and \(K_i=F_*/F_i\). At a true owner its transferred cofactor
\[
 Q=(F_*+cK_i)/p^2
\]
is a positive integer. Put \(x=t/P_0\), \(z=cK_i/F_*\); then
\[
 p^aQ^b=P_0^a(F_*/P_0^2)^b(1+x)^{a-2b}(1+z)^b,\quad b=0,1.
\]
Here \(0\le t\le W+1\), \(|z|\le |c|/F_1\). We use only the columns \(p^a\) for \(0\le a\le A=\lfloor3h/2\rfloor\), and \(p^aQ\) for \(0\le a\le B=\lfloor h/2\rfloor\). Their number is \(m=A+B+2=2h+O(1)\).

Every \(m\) by \(m\) determinant evaluating these columns on distinct actual owners is an integer. We show that its absolute value is less than one. For the expansion of \((1+x)^{a-2b}(1+z)^b\) in \(x^kz^j\), \(j=0,1\), Cauchy's coefficient bound on the polydisk of radius \(1/2\) gives absolute coefficient bound \(\exp(C(a+b))2^{k+j}\) for an absolute fixed \(C\); the constant column also satisfies it. Define
\[
 \begin{split}
 U&=\log P_0+C,\quad V=\log(F_*/P_0^2)+C,\\
 u&=\log(P_0/[2(W+1)]),\quad v=\log(F_1/[2|c|]).
 \end{split}
\]
All are positive eventually. Factoring out each column's scale and the Cauchy factor, their total logarithmic cost is
\[
 C_0=U\{\tbinom{A+1}{2}+\tbinom{B+1}{2}\}+V(B+1).
\]
For the remaining determinant expand multilinearly in the Taylor features. Only distinct pairs \((k,j)\) survive, because repeating the same feature gives equal columns. The series converge absolutely. For a chosen list of \(m\) distinct features, expansion of the feature determinant gives the bound \(m!\exp[-\sum(ku+jv)]\) after including the factors \(2^{k+j}\). Let \(S_m\) be the sum of the \(m\) smallest feature weights \(ku+jv\) over \(k\ge0,j=0,1\), counting each pair separately even at ties. For any \(0<\delta<1\), the full determinant therefore satisfies
\[
 \log|\det|\le C_0-(1-\delta)S_m+\log(m!)
             +m\log\left(\sum_{k\ge0,\ j=0,1}
                                 e^{-\delta(ku+jv)}\right),
\]
if it is nonzero. Indeed hold out the factor \(\exp[-(1-\delta)S_m]\) and bound the remaining ordered feature sum by the full \(m\)-th power of the convergent weight sum. No independence of points or owner phases is used.

## 3. Exact weight comparison

For given counts \(m_0+m_1=m\) in the two layers, the cheapest weights fill the first \(m_0\) and \(m_1\) horizontal indices, so their sum is
\[
 u\{\tbinom{m_0}{2}+\tbinom{m_1}{2}\}+v m_1.
\]
As a quadratic in \(m_1\), its real minimum has \(m_0-m_1=v/u\); the integer constrained minimum is the nearest integer in range. Here \(v/u=h+o(1)\) since \(w=o(\ell^2/L)\), \(\log P_0=\ell+o(1)\). The chosen layer counts \(m_0=A+1,m_1=B+1\) differ from this optimal pair by \(O(1)\) each (the real minimizer is interior for large \(h\)). Their weight sum, denoted \(C_1\), differs from \(S_m\) by at most \(O(u)=o(L)\).

We have
\[
 C_1-C_0=(v-V)(B+1)-(U-u)\{\tbinom{A+1}{2}+\tbinom{B+1}{2}\}.
\]
Now \(v-V=2\ell-\log K-O_c(1)\ge(7/4+o(1))\ell\); \(B+1=(1/2+o(1))h\); \(U-u=w+O_c(1)\), and the braced sum is \((5/4+o(1))h^2\). Thus
\[
 S_m-C_0\ge(7/8-o(1))L.
\]
In fact the negative \(O((w+1)h^2)\) is \(o(L)\), by \(w=o(\ell^2/L)\) and \(\ell^2/L\to\infty\).

Choose \(\delta=\ell/(32L)\), which tends to zero. Since \(S_m\le C_1=(7/4+o(1))hL\), the loss \(\delta S_m\le(7/128+o(1))L\). Moreover \(\delta u\to\infty,\ \delta v\to\infty\), so the geometric weight sum stays bounded, and \(m\log m=o(L)\). The determinant upper bound is therefore \(\log|\det|\le-(7/8-7/128-o(1))L\), impossible for a nonzero integer. Every such determinant vanishes.

If there are fewer than \(m\) actual prime owners the theorem already holds with \(O(h)\) exceptions. Otherwise the integer evaluation matrix has rank less than \(m\), so a nonzero rational coefficient vector yields two polynomials \(G,S\in\mathbb Q[p]\), degrees at most \(A,B\), not both zero, with
\[
                         G(p)+Q S(p)=0
\]
at every actual owner in the corridor. Clear denominators if desired. This is an exact rational-function relation across physical rows, not an approximation to the individual cofactor.

## 4. From the algebraic relation to actual row concentration

Set \(R(p)=p^2G(p)+F_* S(p)\). The physical parent identity gives
\[
                    R(p)+c K_i S(p)=0.
\]
If \(S\equiv0\), all owner primes are zeros of the nonzero \(G\), so there are at most \(A\). If \(R\equiv0\) and \(S\not\equiv0\), every owner prime is a zero of \(S\), because \(cK_i\ne0\). Otherwise both polynomials are nonzero, of degree at most \(A+2=O(h)\).

Shift the real coordinate to \(t=p-P_0\). For every complex zero of either polynomial remove the integer or two integers nearest to its real part (ties allowed). There are \(O(h)\) such exceptional integers; this also removes every integer zero. For all remaining integers the distance to each complex zero is at least \(1/2\). For any two remaining owner primes \(p,p'\) in the corridor, the triangle inequality gives
\[
 (2W+3)^{-1}\le |p-\rho|/|p'-\rho|\le 2W+3
\]
for every complex zero \(\rho\) of either polynomial. Factorization over the complex numbers then gives
\[
 |\log|R(p)/S(p)|-\log|R(p')/S(p')||
 \le(\deg R+\deg S)\log(2W+3)=O(h(1+w)).
\]
At true owners \(K_i=-R(p)/(c S(p))>0\), hence the same bound holds for \(|\log K_i-\log K_{i'}|\). If there is no remaining owner the claim is trivial; otherwise all remaining logarithmic row ratios lie in a single interval of this length. Each exceptional prime is associated with at most one row by the initial no-repeat argument. Finally adjacent factorial indices make \(\log(F_j/F_i)\ge(j-i)\log(n_0+1)\), while dyadic indices have exactly \((j-i)\log2\). Since \(h(1+w)=o(\ell)\) and \(h=o(\ell/\log L)\), with \(\log(n_0+1)=O(\log L)\) for factorial blocks, the stated counts follow. For a general divisibility chain, distinct logarithmic row coordinates are separated by at least \(\log2\).

This proof gives lower-height chronological rigidity via exact actual cofactors. It does not require arbitrary prime descriptions, does not establish that owners of all physical rows fall in a common corridor, and is not a fixed-shift squarefree-infinitude theorem.

## 5. The two-layer argument at arbitrary growing depths

The same method has a useful higher-depth form. Retain the chain and $L,\ell,h$ above, but let $e=e(L)$ be an integer with $2\le e\le h$, and assume
\[
 \ell=o(L),\qquad \frac{e\ell^2}{L\log L}\longrightarrow\infty,
 \qquad \log K\le e\ell/4.
\]
Choose $\log L=o(w)$ and $w=o(e\ell^2/L)$, put $W=\exp(w)$, and count actual owners $p\in[P,P+W]$ with $p^e\mid F_i+c$. Apart from $O(h)$ primes and their associated rows, all owners have $\log K_i$ in one interval of length $O(h(1+w))=o(e\ell)$. In particular the corresponding factorial and dyadic row counts are $o(e\ell/\log(n_0+1))$ and $o(e\ell)$, respectively. These are depth-$e$ owners only.

Indeed $K<p^e$, hence each prime owns at most one physical row just as before. Use $Q=(F_*+cK_i)/p^e$, so the normalized analytic factors are $(1+x)^{a-eb}(1+z)^b$ for $b=0,1$. The same Cauchy coefficient bound becomes $\exp(C(a+eb))2^{k+j}$. Set $U=\log P_0+C$, $V=\log(F_*/P_0^e)+Ce$ and retain $u,v$ from §2; if $V$ is negative this is just a positive column scale smaller than one. Choose $m=\lfloor2h\rfloor+2$ and choose the integer layer counts $m_0,m_1$ to minimize $u\{\binom{m_0}{2}+\binom{m_1}{2}\}+v m_1$ subject to $m_0+m_1=m$. Since $e\le h$ and $w=o(e\ell/h)$, we have $w=o(\ell)$ and $v/u=(1+o(1))h$, so $m_0=(3/2+o(1))h$, $m_1=(1/2+o(1))h$. Both are positive. Take the columns of degrees $0\le a<m_0$ in layer zero and $0\le a<m_1$ in layer one. In this choice the cheapest Taylor sum $S_m$ is exactly the integer-layer expression evaluated at $m_0,m_1$.

The cost comparison is
\[
 S_m-C_0=(v-V)m_1-(U-u)\{\tbinom{m_0}{2}+\tbinom{m_1}{2}\}
       \ge (3/8-o(1))eL,
\]
using $v-V=e\ell-\log K-O_c(e)\ge(3/4-o(1))e\ell$, $U-u=w+O(1)$, and $(w+1)h^2=o(eL)$. The Taylor sum is $(7/4+o(1))hL$. Put $\delta=e\ell/(64L)\le1/64$, so $\delta S_m=(7/256+o(1))eL$. Because $\delta u\asymp e\ell^2/L\to\infty$ and $\delta v\ge\delta u$ eventually, the weight sum in §2 is bounded; $m\log m=o(eL)$ follows from $e\ell^2/(L\log L)\to\infty$. Thus every nonzero integer determinant would again have absolute value less than one.

The resulting polynomials $G,S$ have degrees $<m_0,<m_1$ respectively and satisfy $G(p)+Q S(p)=0$. Replace $R$ in §4 by $R=p^eG+F_*S$, of degree $O(h+e)=O(h)$; the same root-distance argument gives at most $O(h)$ exceptional prime owners and logarithmic row variation $O(h(1+w))=o(e\ell)$. Finally $h=o(e\ell/\log L)$ is exactly the strengthened scale hypothesis, proving the stated exceptional-row bounds. For $e$ comparable to $h$, this permits $\ell/\log L\to\infty$; at small depths it reduces to the square-scale hypothesis. The conclusion still does not bound arbitrary scattered owners or establish fixed-shift squarefree infinitude.
