// Exact combinatorial checks for universal strict depth proof.
// All finite cases and algebraic step counts, no floating root fitting.
const assert=(v,m)=>{if(!v)throw Error(m);};
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
const rat=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]};
const mul=(x,y)=>rat(x[0]*y[0],x[1]*y[1]);const div=(x,y)=>rat(x[0]*y[1],x[1]*y[0]);
const fac=n=>{let t=1n;for(let i=1;i<=n;i++)t*=BigInt(i);return t};
const rising=(P,Q,n)=>{let r=rat(1);for(let i=0;i<n;i++)r=mul(r,rat(BigInt(P)+BigInt(i)*BigInt(Q),Q));return r};
const binom=(P,Q,n)=>{let r=rat(1);for(let i=0;i<n;i++)r=mul(r,rat(BigInt(P)-BigInt(i)*BigInt(Q),Q));return div(r,rat(fac(n)))};
const k0=(e,n)=>{let P=1+(e+1)*n;return div(rising(P,e*e,n),rat(BigInt(P)*fac(n)))};
const k1=(e,n)=>{let s=(e+1)/3,np=n-s+1,a=n-2*s+1,P=1+(e+1)*np;return div(mul(binom(P,e,s),rising(P,e*e,a)),rat(BigInt(P)*fac(a)))};
for(let [e,F] of [[8,2],[14,2],[14,4]]){
 let n=e-1,a=div(k0(e,n),k1(e,n)),b=div(k0(e,n+F),k1(e,n+F)),ratio=div(b,a);
 assert(ratio[0]<ratio[1],"ratio equality "+e+","+F);
 console.log("Exact ratio check",e,F,ratio.map(String).join("/"));
}
function terms(e,j,F){
 let N=e*e,L=e*(e-1),h=2*L-1,g=[e+1,2*e-1,h,h-e+2,(2*e+2)*L+e-2],out=[];
 for(let ne=0;ne*g[4]<=j;ne++)
  for(let nc=0;ne*g[4]+nc*g[2]<=j;nc++)
   for(let nd=0;ne*g[4]+nc*g[2]+nd*g[3]<=j;nd++)
    for(let nb=0;ne*g[4]+nc*g[2]+nd*g[3]+nb*g[1]<=j;nb++){
     let a=j-ne*g[4]-nc*g[2]-nd*g[3]-nb*g[1];if(a%g[0])continue;let na=a/g[0];
     if((1+(e+1)*(na+nb)-nc-nd)%F===0)out.push([na,nb,nc,nd,ne]);
    }
 return out;
}
for(let e=3;e<=60;e++)for(let F=2;F<=e*e;F++)if(e*e%F===0&&(e%2===1||F%2===0)){
 let n=e-1+F*Math.ceil((e-2)/F),j=(e+1)*n;
 if(e%2===0&&e%3===2&&F<=4&&e>=8){
  let t=terms(e,(e+1)*(e-1),F),d=Number(gcd(BigInt(F),BigInt(e-2)));
  assert(t.length===(d===F?2:1),"early trace count "+e+","+F);
  if(d===F){
   t=terms(e,(e+1)*(e-1+F),F);
   assert(t.length===2&&t.every(x=>x.slice(2).every(y=>y===0)),"second early trace count");
  }
 } else {
  let t=terms(e,j,F);
  assert(t.length===1&&t[0][0]===n&&t[0].slice(1).every(y=>y===0),"minimal trace "+e+","+F);
 }
}
console.log("PASS: exact finite ratio comparisons and all orbit divisors for e3..60.");
