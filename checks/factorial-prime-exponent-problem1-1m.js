// Node-compatible JavaScript, exact BigInt rational elimination.
// Structural enumeration: p largest prime <= n, active suffix length h<a<p,
// rad(product suffix)=rad(a!). Necessary for infinitely many large prime exponents.
const N=1000000,pr=[],sp=new Int32Array(N+1),idx=new Int32Array(N+1);
for(let i=2;i<=N;i++){if(!sp[i]){sp[i]=i;pr.push(i);idx[i]=pr.length}for(let p of pr){if(p>sp[i]||p*i>N)break;sp[p*i]=p}}
function fac(n){let v=[];while(n>1){let q=sp[n],c=0;while(n%q===0){n/=q;c++}v.push([q,c])}return v}
let cand=[],p=2;
for(let n=3;n<=N;n++){if(sp[n]===n){p=n;continue}let S=new Set(),mx=0;for(let h=1;h<=n-p;h++){for(let[q,v]of fac(n-h+1)){S.add(q);if(q>mx)mx=q}if(S.size===idx[mx]){let amax=Math.min(p-1,(pr[idx[mx]]??(N+1))-1);if(amax>h)cand.push({n,p,h,amin:Math.max(mx,h+1),amax})}}}
const abs=x=>x<0n?-x:x,gcd=(a,b)=>{a=abs(a);b=abs(b);while(b){let t=a%b;a=b;b=t}return a}
function F(a,b=1n){if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]}
function add(x,y){return F(x[0]*y[1]+y[0]*x[1],x[1]*y[1])}
function neg(x){return [-x[0],x[1]]}
function mul(x,y){return F(x[0]*y[0],x[1]*y[1])}
function div(x,y){return F(x[0]*y[1],x[1]*y[0])}
function sol(c,a){let fs=Array.from({length:c.h},(_,i)=>new Map(fac(c.n-c.h+1+i)));let qs=[...new Set(fs.flatMap(x=>[...x.keys()]))];let b=new Map();for(let i=2;i<=a;i++)for(let[q,v]of fac(i))b.set(q,(b.get(q)||0)+v);let mat=qs.map(q=>[...fs.map(x=>F(BigInt(x.get(q)||0))),F(BigInt(b.get(q)||0))]);let rk=0,piv=[];for(let j=0;j<c.h;j++){let k=rk;while(k<mat.length&&mat[k][j][0]===0n)k++;if(k===mat.length)continue;[mat[rk],mat[k]]=[mat[k],mat[rk]];let p=mat[rk][j];for(let i=j;i<=c.h;i++)mat[rk][i]=div(mat[rk][i],p);for(let k=0;k<mat.length;k++)if(k!==rk&&mat[k][j][0]!==0n){let p=mat[k][j];for(let i=j;i<=c.h;i++)mat[k][i]=add(mat[k][i],neg(mul(p,mat[rk][i])))}piv.push(j);rk++}if(mat.slice(rk).some(row=>row[c.h][0]!==0n))return {consistent:false,rank:rk};if(rk<c.h)return {consistent:true,rank:rk};let x=Array(c.h).fill(null);for(let i=0;i<rk;i++)x[piv[i]]=mat[i][c.h];return {consistent:true,rank:rk,x:x.map(z=>z.map(String).join("/")),nonzero:x.every(z=>z[0]!==0n)}}
let good=[],rankDef=[],tests=0;
for(let c of cand)for(let a=c.amin;a<=c.amax;a++){tests++;let z=sol(c,a);if(z.rank<c.h)rankDef.push({...c,a,...z});if(z.consistent&&z.nonzero)good.push({...c,a,...z})}
let ns=[...new Set(good.map(c=>c.n))];
if (cand.length!==816 || new Set(cand.map(c=>c.n)).size!==811 || tests!==2220 || good.length!==43 || ns.length!==40 || rankDef.length) throw new Error("Unexpected census");
const special=new Map([[9,[4,["1/1","1/2"]]],[10,[6,["1/1","1/1","1/1"]]],[25,[5,["1/1","1/2"]]],[81,[6,["1/1","1/2"]]]]);
for (const n of ns) {
 const hits=good.filter(c=>c.n===n);
 if(hits.some(c=>c.h===1)) continue;
 const cert=special.get(n); if(!cert || !hits.some(c=>c.a===cert[0] && JSON.stringify(c.x)===JSON.stringify(cert[1]))) throw new Error("Missing universal construction for "+n);
}
console.log(JSON.stringify({cands:cand.length,eligibleN:new Set(cand.map(c=>c.n)).size,tests,good:good.length,goodN:ns.length,rankDef,ns,details:good},null,2));
