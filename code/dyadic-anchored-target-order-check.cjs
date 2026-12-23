// Exact BigInt sanity checks for the anchored-shell target-order argument.
// Constructed small examples only, not a squarefree-infinitude test.
const abs=a=>a<0n?-a:a;
const gcd=(a,b)=>{a=abs(a);b=abs(b);while(b){let t=a%b;a=b;b=t}return a};
const mod=(a,m)=>(a%m+m)%m;
function pow(a,e,m){let x=1n;a=mod(a,m);while(e){if(e&1n)x=x*a%m;a=a*a%m;e>>=1n}return x}
function prime(p){for(let d=2;d*d<=p;d++)if(p%d===0)return false;return p>=2}
function fac(n){let a=[];for(let d=2;d*d<=n;d++)if(n%d===0){a.push(d);while(n%d===0)n/=d}if(n>1)a.push(n);return a}
function mu(n){let f=fac(n);for(let p of f)if(n%(p*p)===0)return 0;return f.length%2?-1:1}
function phi(n){let x=n;for(let p of fac(n))x=x/p*(p-1);return x}
function cycl(a,b,q){let n=1n,d=1n;for(let i=1;i<=q;i++)if(q%i===0){let s=mu(q/i);if(!s)continue;let f=a**BigInt(i)-b**BigInt(i);if(s>0)n*=f;else d*=f;}if(n%d!==0n)throw Error("cyclotomic division");return n/d}
function ord(a,p){let d=p-1;for(let q of fac(d)){while(d%q===0&&pow(BigInt(a),BigInt(d/q),BigInt(p))===1n)d/=q}return d}
function sf(n){if(n<0)n=-n;for(let d=2;d*d<=n;d++)if(n%(d*d)===0)return false;return n>0}
let cases=0,ordinary=0,wief=0,maxq=0,phase=0;
for(let b=2;b<=60;b++)for(let p=3;p<=101;p+=2){
 if(!prime(p)||b%p===0)continue;
 let d=ord(b,p),P=BigInt(p*p),w=pow(BigInt(b),BigInt(d),P)===1n,m=w?d:d*p;
 for(let l of fac(d)){
  let H=l,q=1,tmp=d;while(tmp%l===0){q*=l;tmp/=l}q/=l;if(q<2)continue;
  let mp=m/Number(gcd(BigInt(m),BigInt(H))),v=mp/q;if(v===1)continue;
  let t=v,n=1+H*t,c=Number(mod(-pow(BigInt(b),BigInt(n),P),P));
  while(c<500000&&(!sf(b+c)||gcd(BigInt(b),BigInt(c))!==1n))c+=p*p;
  if(c>=500000)continue;
  if(cycl(-BigInt(c),BigInt(b),q)%P!==0n)throw Error("cyclotomic-square contact");
  let ok=0,hit=0;
  for(let z=1;z<=mp;z++){if(z%l===0)continue;ok++;if(pow(BigInt(b),BigInt(1+H*z),P)===mod(-BigInt(c),P))hit++}
  if(hit*phi(q)*v!==ok)throw Error("relative phase density");
  if(d<q*H)throw Error("rank lower bound");
  phase+=ok;cases++;if(w)wief++;else ordinary++;maxq=Math.max(maxq,q);
 }
}
const result={cases,ordinary,wief,maxq,phase};
if(cases!==605||ordinary!==599||wief!==6||phase!==407912)throw Error("unexpected case counts");
console.log(JSON.stringify(result,null,2));
