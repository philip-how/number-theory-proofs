\\ Exact monic product/remainder-tree checker.
default(parisizemax,1500000000)
pp(v,l,r)={if(l==r,return(x-v[l]));my(m=(l+r)\2);pp(v,l,m)*pp(v,m+1,r)}
mk(v,l,r)={if(l==r,return([x-v[l]]));my(m=(l+r)\2,L=mk(v,l,m),T=mk(v,m+1,r));[L[1]*T[1],L,T]}
ev(f,T)={if(#T==1,return(polcoef(f%T[1],0)));my(L=T[2],R=T[3]);ev(f%L[1],L)*ev(f%R[1],R)}
chk(F,v,R)={my(T=mk(v,1,#v));gcd(lift(ev(F%T[1],T)),R)}
R=(76!+209)/(11*19*83); C=100000; M=1000000; B=10000
if(gcd(R,C!)!=1,error("small factor"))
F=pp(vector(C,j,Mod(-j,R)),1,C)
a=Mod(1,R);v=vector(B);j=0;E=List()
for(m=1,M,a*=m;c0=(-lift(a))%R;if(c0>=1&&c0<=C,listput(E,[m,c0]);print("FULL CONTACT ",m," ",c0),j++;v[j]=a);if(j==B||(m==M&&j>0),g=chk(F,vector(j,k,v[k]),R);print("THROUGH ",m," gcd ",g);if(g!=1,error("contact"));j=0))
if(Vec(E)!=[[76,209],[77,16093]],error("unexpected full contacts"))
