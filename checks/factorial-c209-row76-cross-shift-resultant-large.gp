\\ Independent monic resultant checker, alternate packet size.
default(parisizemax,2000000000)
pp(v,l,r)={if(l==r,return(x-v[l]));my(m=(l+r)\2);pp(v,l,m)*pp(v,m+1,r)}
chk(F,v,R)={my(G=pp(v,1,#v));gcd(lift(polresultant(G,F%G)),R)}
R=(76!+209)/(11*19*83); C=100000; M=1000000; B=11111
if(gcd(R,C!)!=1,error("small factor"))
F=pp(vector(C,j,Mod(-j,R)),1,C)
a=Mod(1,R);v=vector(B);j=0;E=List()
for(m=1,M,a*=m;c0=(-lift(a))%R;if(c0>=1&&c0<=C,listput(E,[m,c0]);print("FULL CONTACT ",m," ",c0),j++;v[j]=a);if(j==B||(m==M&&j>0),g=chk(F,vector(j,k,v[k]),R);print("THROUGH ",m," gcd ",g);if(g!=1,error("contact"));j=0))
if(Vec(E)!=[[76,209],[77,16093]],error("unexpected full contacts"))
