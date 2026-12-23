// Exact finite sanity checks for genuine prime-multiplier cancellation.
// Shifts are constructed for each local example, not a fixed-shift infinitude test.
const abs=x=>x<0n?-x:x,mod=(x,m)=>(x%m+m)%m;
const gcd=(a,b)=>{a=abs(a);b=abs(b);while(b){let z=a%b;a=b;b=z}return a};
function pow(a,e,m){a=mod(a,m);let x=1n;for(;e;e>>=1n,a=a*a%m)if(e&1n)x=x*a%m;return x}
function prime(p){if(p<2)return false;for(let j=2;j*j<=p;j++)if(p%j===0)return false;return true}
function fac(n){let a=[];for(let p=2;p*p<=n;p++)if(n%p===0){a.push(p);while(n%p===0)n/=p}if(n>1)a.push(n);return a}
function mu(n){let a=fac(n);for(let p of a)if(n%(p*p)===0)return 0;return a.length%2?-1:1}
function ord(a,N,phi){let d=phi;for(let p of fac(d))while(d%p===0&&pow(a,BigInt(d/p),N)===1n)d/=p;return d}
function cycl(a,b,d){let x=1n,y=1n;for(let j=1;j<=d;j++)if(d%j===0){let s=mu(d/j);if(s){let z=a**BigInt(j)-b**BigInt(j);if(s>0)x*=z;else y*=z}}if(x%y!==0n)throw Error("cycl div");return x/y}
function sf(n){if(n<0)n=-n;for(let j=2;j*j<=n;j++)if(n%(j*j)===0)return false;return n>0}
let counts={cases:0,ordinary:0,wief:0,noCancel:0,wild:0,tame:0,ordinaryOutsideH:0,rankBound:0,norm:0,maxQ:0,maxD:0};
let examples={wild:null,tame:null};
for(let b=2;b<=20;b++)for(let p=3;p<=47;p+=2){
 if(!prime(p)||b%p===0)continue;
 let P=BigInt(p*p),db=ord(BigInt(b),BigInt(p),p-1),m=ord(BigInt(b),P,p*(p-1)),ordinary=m===p*db;
 for(let H=1;H<=8;H++)for(let t=2;t<=43;t++)if(prime(t)){
 let n=1+H*t,c=Number(mod(-pow(BigInt(b),BigInt(n),P),P));
 while(c<100000&&(!sf(b+c)||gcd(BigInt(b),BigInt(c))!==1n||c<=1))c+=p*p;
 if(c>=100000)continue;
 let u=mod(-BigInt(c)*pow(BigInt(b),BigInt(p*(p-1)-1),P),P),d=ord(u,BigInt(p),p-1),q=ord(u,P,p*(p-1));
 let mp=m/Number(gcd(BigInt(m),BigInt(H))),cancel=mp%t===0;
 if(q!==mp/Number(gcd(BigInt(mp),BigInt(t)))||q<=1)throw Error("q");
 if(cycl(-BigInt(c),BigInt(b),d)%BigInt(p)!==0n)throw Error("norm");counts.norm++;
 if(cancel&&t===p){
  if(!ordinary||q!==d||db!==d*Number(gcd(BigInt(db),BigInt(H))))throw Error("wild");
  if(cycl(-BigInt(c),BigInt(b),d)%P!==0n)throw Error("wild square norm");
  counts.wild++;if(!examples.wild)examples.wild={b,p,H,t,c,d,q,m,mp}
 }else if(cancel){
  if(db%t!==0||(p-1)%t!==0)throw Error("tame");
  counts.tame++;if(!examples.tame)examples.tame={b,p,H,t,c,d,q,m,mp}
 }else{
  if(db!==d*Number(gcd(BigInt(db),BigInt(H))))throw Error("no-cancel rank");
  counts.noCancel++;counts.rankBound++;
 }
 if(ordinary&&H%p!==0&&t!==p){
  if(q!==p*d)throw Error("ordinary q");
  if(!cancel&&mp!==p*d)throw Error("ordinary period");
  if(cancel&&db!==t*d*Number(gcd(BigInt(db),BigInt(H))))throw Error("ordinary tame formula");
  counts.ordinaryOutsideH++;
 }
 counts.cases++;if(ordinary)counts.ordinary++;else counts.wief++;counts.maxQ=Math.max(counts.maxQ,q);counts.maxD=Math.max(counts.maxD,d);
 }}
if(counts.cases!==26982||counts.ordinary!==25918||counts.wief!==1064||counts.noCancel!==23342||counts.wild!==1445||counts.tame!==2195||counts.ordinaryOutsideH!==24098)throw Error("unexpected test counts");
console.log(JSON.stringify({counts,examples},null,2));
