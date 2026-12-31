\\ Exact full field discriminant cross-check (PARI/GP 2.17).
default(parisizemax,1073741824);
tracepoly(n,x)={my(U=2,V=x,W); if(n==0,return(U)); for(i=2,n,W=x*V-U;U=V;V=W);return(V)};
lambda(n,p,T)={my(f=if(kronecker(3*T,p)==1,1,2),N=p^f-1,s=2,x,V); while(1,x=Mod(2+3/2^(n-2),p^s); V=lift(tracepoly(N,x)-2); if(V!=0,return(valuation(V,p)/2)); s*=2)};
check(n,k)={my(m=n-2,A=2^n+3,T=core(A),r=ceil(m/k),g=gcd(k,m),D=(3*T)^k*2^(2*(k-g)),F=factor(k),p,a,h,d,b,c,P,Ep,f); for(i=1,matsize(F)[1],p=F[i,1];a=F[i,2];d=valuation(3*T,p);if(p==3, b=0, h=valuation(A,p); b=if(h>0,(h-1)\2,lambda(n,p,T)-1));c=min(a,b);P=k/p^c;Ep=2*a*k-4*(k-P)/(p-1)+P*d;D*=p^(Ep-k*d));f=x^(2*k)-(2+3/2^m)*2^(r*k)*x^k+2^(2*r*k);if(nfdisc(f)!=D,error("Discriminant mismatch"));print([n,k,1]);};
check(5,15);check(5,21);check(4,15);check(17,35);check(57,15);check(10,9);check(57,25);
print("PASS: all seven exact composite-degree field discriminants");
