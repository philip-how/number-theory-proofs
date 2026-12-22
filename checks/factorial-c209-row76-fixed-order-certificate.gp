\\ Fixed arithmetic certificate for R=(76!+209)/(11*19*83).
\\ Verifies only the stated residual and cutoff; no factorization output required.
\\ GP 2.17.2; polynomial checks may take several minutes.
default(parisizemax,2500000000);
pp(v,l,r)={if(l==r,return(x-v[l]));my(m=(l+r)\2);pp(v,l,m)*pp(v,m+1,r)};
mk(v,l,r)={if(l==r,return([x-v[l]]));my(m=(l+r)\2,L=mk(v,l,m),T=mk(v,m+1,r));[L[1]*T[1],L,T]};
ev(f,T)={if(#T==1,return(polcoef(f%T[1],0)));my(L=T[2],R=T[3]);ev(f%L[1],L)*ev(f%R[1],R)};
chk(F,v,R)={my(T=mk(v,1,#v));gcd(lift(ev(F%T[1],T)),R)};
lv(a,e)={my(u=2,v=a,w,z,j=logint(e,2));forstep(k=j,0,-1,w=u^2-2;z=u*v-a;if(bittest(e,k),u=z;v=v^2-2,u=w;v=z));u};
R=(76!+209)/(11*19*83);
LIM=10000000;D=510510;M=500000;B=20000;
if(type(R)!="t_INT"||gcd(R,30)!=1||isprime(R),error("incorrect fixed residual"));
if(D*M!=255255000000,error("incorrect grid"));
forprime(t=2,17,if(t^(2*logint(LIM,t)+1)<=6*D*M,error("wheel threshold")));
ordinary()={
  my(a=Mod(2,R),e,v,z,F,d,k=0,g);
  for(rep=1,2,forprime(t=2,LIM,e=t;while(e*t<=LIM,e*=t);a=a^e));
  if(gcd(lift(a)-1,R)!=1,error("ordinary stage1"));
  v=List();z=Mod(1,R);for(i=0,D-1,if(gcd(i,D)==1,listput(v,z));z*=a);v=Vec(v);
  if(#v!=92160,error("baby count"));F=pp(v,1,#v);d=a^D;z=Mod(1,R);v=vector(B);
  for(j=1,M,z*=d;k++;v[k]=z;if(k==B||j==M,g=chk(F,vector(k,i,v[i]),R);if(g!=1,error("ordinary contact"));print("ordinary through ",j," OK");k=0));
};
lucas(seed)={
  my(a=seed,e,v,u,z,w,F,d,k=0,g);
  for(rep=1,2,forprime(t=2,LIM,e=t;while(e*t<=LIM,e*=t);a=lv(a,e)));
  if(gcd(lift(a)-2,R)!=1,error("Lucas stage1"));
  v=List();u=Mod(2,R);z=a;for(i=0,D-1,if(gcd(i,D)==1,listput(v,u));w=a*z-u;u=z;z=w);v=Vec(v);
  if(#v!=92160,error("baby count"));F=pp(v,1,#v);d=lv(a,D);u=Mod(2,R);z=d;v=vector(B);
  for(j=1,M,k++;v[k]=z;if(k==B||j==M,g=chk(F,vector(k,i,v[i]),R);if(g!=1,error("Lucas contact"));print("Lucas ",lift(seed)," through ",j," OK");k=0);w=d*z-u;u=z;z=w);
};
ordinary();
lucas(Mod(3,R));
lucas(Mod(7,R)/4);
print("All exact checks passed for R.");
