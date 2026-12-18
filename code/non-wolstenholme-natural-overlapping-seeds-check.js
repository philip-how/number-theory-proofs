'use strict';
// Exact certificate for non-Wolstenholme lower natural density >25.375%,
// assuming the previously obtained 25.37% lower bound and the local test.
const earlySeeds=[[53000,79000,673000,106500,113000,[0,[0,[0,[1,[0,[1,[[169000,752000,671500]],[[191000,736000,673500]]],[[185500,740000,672000]]],[[258000,683000,672000]]],[1,[[191000,736000,672000]],[[257000,682500,672000]]]],[0,[[191000,736000,676500]],[[191000,724000,675000]]]],[0,[[191000,724000,675500]],[0,[[176000,724000,675000]],[1,[[146000,737500,672500]],[[219000,676000,671500]]]]]]],[61000,92000,679000,113000,119800,[0,[0,[0,[1,[[271500,687500,688000]],[[313500,655500,690000]]],[1,[[266500,681000,686500]],[[317000,640500,688000]]]],[0,[1,[[254000,680000,686500]],[[311000,634000,688500]]],[1,[[239000,679000,686500]],[[299000,634000,690000]]]]],[0,[0,[1,[[227000,679000,687000]],[[314000,604000,686500]]],[1,[[282000,616000,680500]],[[363000,546000,682000]]]],[0,[1,[[296000,592000,680000]],[[371000,524000,682000]]],[1,[0,[[294000,586000,681000]],[[296000,574500,680500]]],[0,[1,[[371000,517000,681500]],[[359000,529000,685500]]],[1,[0,[[371000,511000,682000]],[1,[[371000,507000,681500]],[[353000,529000,684500]]]],[[436000,448500,680500]]]]]]]]]];
const stages=[[104000,106500,[0,[[872500,680000]],[[867500,681750]]]],[101000,104000,[[886250,679250]]],[98000,101000,[[907500,678750]]],[95000,98000,[[929500,678500]]],[92000,95000,[0,[0,[[960750,677750]],[[955500,678250]]],[[948500,679250]]]],[90000,92000,[[976000,679500]]],[88000,90000,[[994500,679750]]],[86000,88000,[[1013250,680000]]],[84000,86000,[[1017250,681250]]],[82000,84000,[[1019500,682750]]],[80000,82000,[[1021500,684250]]],[78000,80000,[[1024000,685750]]],[75000,78000,[[1026250,687250]]],[71000,75000,[[1029250,689250]]],[66000,71000,[[1033500,692250]]]];
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function Q(a,b=1){a=BigInt(a);b=BigInt(b);let g=gcd(a,b);if(b<0n)g=-g;return [a/g,b/g];}
const add=(a,b)=>Q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);
const sub=(a,b)=>Q(a[0]*b[1]-a[1]*b[0],a[1]*b[1]);
const mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]);
const cmp=(a,b)=>a[0]*b[1]<b[0]*a[1]?-1:a[0]*b[1]>b[0]*a[1]?1:0;
const max=(a,b)=>cmp(a,b)>=0?a:b, min=(a,b)=>cmp(a,b)<=0?a:b;
const z=Q(0),u=Q(1),half=Q(1,2),A=Q(289,1656),vx=[z,Q(1,23),Q(1,17),Q(1,7),u];
function V(x){
 if(cmp(x,vx[1])<0||cmp(x,u)>0)return z;
 if(cmp(x,vx[2])<0)return sub(mul(Q(23),x),u);
 if(cmp(x,vx[3])<0)return mul(Q(6),x);
 return sub(u,x);
}
function area_pos(a,b,w){
 if(cmp(a,z)>0||cmp(b,z)>0){
  if(cmp(a,z)>=0&&cmp(b,z)>=0)return mul(mul(w,half),add(a,b));
  const top=max(a,b),den=sub(max(a,b),min(a,b));
  return mul(mul(w,half),div(mul(top,top),den));
 }
 return z;
}


const alpha=Q(2537,10000),delta=Q(25375,100000),scale=1000000;
const f=x=>Q(x,scale),sq=x=>mul(x,x);
function allowed(I){
 const out=[];let e=z,d=z;
 for(const [a,b] of I){
   const c=add(e,div(d,alpha));if(cmp(c,a)<0)out.push([c,a]);
   d=add(max(z,sub(d,mul(alpha,sub(a,e)))),mul(sub(u,alpha),sub(b,a)));e=b;
 }
 const c=add(e,div(d,alpha));if(cmp(c,u)<0)out.push([c,u]);
 return out;
}
const covered=(a,b,I)=>I.some(([l,r])=>cmp(l,a)<=0&&cmp(b,r)<=0);
function test(S,C,th,J){
 const I=J.map(row=>row.map(f)),U=allowed(I);
 const K=[...vx,...S.flatMap(s=>vx.map(t=>mul(s,t))),...I.flat(),...U.flat()].sort(cmp);
 let l=z,L=z,P=z,RHS=A,F=mul(delta,th);
 for(let j=0;j<S.length;j++)RHS=add(RHS,mul(A,mul(C[j],S[j])));
 for(const r of K){
   if(cmp(r,l)<=0)continue;
   let R=V(r),w=sub(r,l);for(let j=0;j<S.length;j++)R=add(R,mul(C[j],V(div(r,S[j]))));
   const inside=covered(l,r,I);
   F=add(F,area_pos(sub(L,th),sub(R,th),w));
   if(inside)F=sub(F,area_pos(sub(th,L),sub(th,R),w));
   else P=max(P,L);
   if(covered(l,r,U)&&cmp(P,th)<0){
     let g=sub(th,P),s;
     if(cmp(R,P)<=0)s=g;
     else{
       const rise=sub(R,L),t0=div(sub(P,L),rise),t1=min(u,div(sub(th,L),rise));
       const q1=max(z,sub(th,R));
       s=add(mul(t0,g),mul(half,mul(sub(t1,t0),add(g,q1))));
     }
     F=sub(F,mul(alpha,mul(w,s)));
   }
   if(!inside)P=max(P,R);L=R;l=r;
 }
 return sub(F,RHS);
}
const C0=add(mul(Q(1,8),add(Q(1,17),Q(1,7))),mul(Q(1,4),A));
function allowance([a,b]){
 const zl=div(u,f(b)),zh=div(u,f(a));
 return div(mul(C0,sq(sub(zh,zl))),mul(zl,sq(zl)));
}
let count=0,worst=Q(-1);
function check(box,T,I){
 if(T.length===3){
  const [j,L,R]=T;if(!Number.isInteger(j)||j<0||j>=box.length)throw Error('invalid subdivision');
  const [a,b]=box[j],m=(a+b)>>1;if(!(a<m&&m<b))throw Error('empty subdivision');
  let B=box.slice(),D=box.slice();B[j]=[a,m];D[j]=[m,b];check(B,L,I);check(D,R,I);return;
 }
 if(T.length!==1||T[0].length!==box.length+1||T[0].some(x=>!Number.isInteger(x)||x<0))throw Error('invalid multipliers');
 const TQ=T[0].map(f),theta=TQ.pop();
 const guard=box.reduce((t,B,j)=>add(t,mul(TQ[j],allowance(B))),z);
 let corners=[[]];for(const [a,b] of box){if(!(0<a&&a<b&&b<=scale))throw Error('invalid box');corners=corners.flatMap(c=>[[...c,f(a)],[...c,f(b)]]);}
 for(const S of corners){const val=add(test(S,TQ,theta,I),guard);if(cmp(val,z)>=0)throw Error('nonnegative corrected vertex '+JSON.stringify(box)+' '+val.join('/'));worst=max(worst,val);count++;}
}
function union(X){
 const out=[];
 for(const [a,b] of X.slice().sort(([a],[b])=>a-b)){
   if(!Number.isInteger(a)||!Number.isInteger(b)||!(0<=a&&a<b&&b<=scale))throw Error('bad interval');
   if(out.length&&out.at(-1)[1]>=a)out.at(-1)[1]=Math.max(out.at(-1)[1],b);else out.push([a,b]);
 }
 return out;
}

const seeds=[], earlySlacks=[];
for(const [a,b,t,c,d,T] of earlySeeds){
 const before=test([],[],f(t),[[a,b]]);
 if(cmp(before,z)>=0)throw Error('no early anchor forced');
 earlySlacks.push(before.map(String));check([[a,b],[c,d]],T,[]);seeds.push([c,d]);
}
let I=union(seeds);
for(const [a,b,T] of stages){
 if(I.length!==1||I[0][0]!==b)throw Error('broken cascade');
 check([[a,b]],T,I);I=union([...I,[a,b]]);
}
const fin=test([],[],f(697000),I);
if(cmp(fin,z)>=0)throw Error('no final contradiction');
console.log({vertices:count,worst:worst.map(String),earlySlacks,saturated:I,final:fin.map(String),lowerDensity:'25.375%'});
