\\ Exact checked unit polynomial Bezout identity; 200k factorial residues.
default(parisizemax,3000000000)
pp(v,l,r)={if(l==r,return(x-v[l]));my(m=(l+r)\2);pp(v,l,m)*pp(v,m+1,r)}
R=(76!+209)/(11*19*83);H=200000;a=Mod(1,R);v=vector(H)
for(m=1,H,a*=m;v[m]=a)
G=pp(v,1,H);D=deriv(G);B=gcdext(G,D)
if(poldegree(B[3])!=0||gcd(lift(polcoef(B[3],0)),R)!=1||B[1]*G+B[2]*D!=B[3],error("failed Bezout"))
print("verified ",H)
