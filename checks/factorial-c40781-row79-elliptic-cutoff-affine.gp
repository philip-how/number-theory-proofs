\\ Exact elliptic-order prime-factor cutoff for a fixed residual.
default(parisizemax,2500000000);
default(nbthreads,1);
pp(v,l,r)={if(l==r,return(x-v[l]));my(m=(l+r)\2);pp(v,l,m)*pp(v,m+1,r)};
mk(v,l,r)={if(l==r,return([x-v[l]]));my(m=(l+r)\2,L=mk(v,l,m),T=mk(v,m+1,r));[L[1]*T[1],L,T]};
ev(f,T)={if(#T==1,return(polcoef(f%T[1],0)));my(L=T[2],R=T[3]);ev(f%L[1],L)*ev(f%R[1],R)};
chk(F,v,R)={my(T=mk(v,1,#v));gcd(lift(ev(F%T[1],T)),R)};
A=54721;B=50625*4096;
ea(P,Q)={if(#P==1,return(Q));if(#Q==1,return(P));my(x1=P[1],y1=P[2],x2=Q[1],y2=Q[2],s,x3);
 if(x1==x2,if(y1+y2==0,return([0]));if(y1!=y2,error("mixed x collision"));s=(3*x1^2+2*A*x1+B)/(2*y1),s=(y2-y1)/(x2-x1));
 x3=s^2-A-x1-x2;[x3,-y1+s*(x1-x3)]};
em(P,e)={my(Q=[0],T=P);while(e,if(e%2,Q=ea(Q,T));e=e\2;if(e,T=ea(T,T)));Q};
certify()={
R=(79!+40781)/(13*7263611);
if(type(R)!="t_INT"||R!=9474183793901890148928618514525368591777965498465537608411913358540453763217791139689461416123681733506929267,error("incorrect residual"));

E=ellinit([0,A,0,B,0]);T=[-6000,714000];U=[-4096,0];P=[800,448800];
if(!ellisoncurve(E,T)||!ellisoncurve(E,U)||!ellisoncurve(E,P),error("bad point"));
if(ellmul(E,T,8)!=[0]||ellmul(E,T,4)==[0]||ellmul(E,U,2)!=[0]||ellmul(E,T,4)==U,error("incorrect torsion"));
if(gcd(R,2*abs(E.disc))!=1,error("bad reduction"));
tors=vector(16,k,elladd(E,ellmul(E,T,(k-1)%8),ellmul(E,U,(k-1)\8)));
if(#Set(tors)!=16,error("rational torsion count"));
for(i=1,16,if(#tors[i]>1,for(j=1,2,if(gcd(denominator(tors[i][j]),R)!=1,error("bad torsion denominator")))));
for(i=1,16,for(j=i+1,16,if(#tors[i]>1&&#tors[j]>1,dx=tors[i][1]-tors[j][1];dy=tors[i][2]-tors[j][2];if(gcd(gcd(numerator(dx),numerator(dy)),R)!=1,error("torsion reduction collision")))));

LIM=100000;D=510510;M=200000;PACK=12500;H=D*M;CUTOFF=16*H-2*sqrtint(16*H)-3;
if(CUTOFF+1+2*(sqrtint(CUTOFF)+1)>16*H,error("Hasse bound"));
forprime(t=2,17,if(t^(3*logint(LIM,t)+1)<=16*H,error("wheel threshold")));
P=vector(2,i,Mod(P[i],R));print("stage 1");
for(rep=1,3,forprime(t=2,LIM,e=t;while(e*t<=LIM,e*=t);P=em(P,e);if(#P==1,error("stage1 infinity"))));print("stage 1 done");
v=List();Q=[0];for(i=1,D-1,Q=ea(Q,P);if(#Q==1,error("baby infinity"));if(gcd(i,D)==1,listput(v,Q[1])));
v=Vec(v);if(#v!=92160,error("baby list count"));print("baby points done");
F=pp(v,1,#v);print("baby polynomial done");
T=em(P,D);if(#T==1,error("giant infinity"));Q=[0];v=vector(PACK);k=0;
for(j=1,M,Q=ea(Q,T);if(#Q==1,error("giant infinity"));k++;v[k]=Q[1];
 if(k==PACK||j==M,g=chk(F,vector(k,i,v[i]),R);if(g!=1,error("elliptic-order contact",g));print("giant through ",j," OK");k=0));
print("exact elliptic-order certificate, every prime factor > ",CUTOFF);
};
certify();
