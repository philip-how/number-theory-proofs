// Exact standalone Node.js verifier for nine positive binary terms.
const stages=[{"M":12,"group":[[13,12]],"tabs":[[7,3]],"raw":1208,"canon":38},{"M":60,"group":[[61,60],[11,10]],"tabs":[[41,20],[31,5],[151,15],[331,30],[1321,60]],"raw":7942,"canon":1506},{"M":180,"group":[[181,180],[37,36],[19,18]],"tabs":[[109,36],[73,9],[631,45]],"raw":146,"canon":115},{"M":1620,"group":[[1621,1620],[541,540],[163,162]],"tabs":[[271,135],[811,270],[6481,810],[9721,810],[2593,81]],"raw":154,"canon":102},{"M":11340,"group":[[2269,2268],[757,756],[421,420],[379,378],[211,210]],"tabs":[[71,35],[28351,2835]],"raw":104,"canon":90},{"M":56700,"group":[[701,700],[101,100]],"tabs":[[12601,6300],[6301,2100],[1051,350],[1201,300],[251,50],[4201,525],[7351,525],[601,25],[1801,25],[4051,50]],"raw":4586,"canon":3646},{"M":396900,"group":[[8821,8820],[883,882],[491,490],[197,196]],"tabs":[[29401,14700],[2647,1323],[1471,245]],"raw":11227,"canon":11121},{"M":793800,"group":[],"tabs":[[2801,1400],[2161,1080],[1297,648],[1009,504],[401,200],[17,8],[7841,1960],[3889,648],[433,72],[241,24],[7057,392],[21601,1080],[3361,168],[21169,504]],"raw":24466,"canon":19544},{"M":793800,"extra":[[56701,56700,19200],[45361,22680,10252],[176401,29400,8525],[71443,7938,7594],[32401,3240,7213],[35281,1960,6971],[762049,31752,6710],[2646001,88200,6577],[81001,2025,6528],[41161,735,6472],[141121,1960,6360],[84673,1176,6274]],"canon":6274},{"M":8731800,"group":[[14851,14850],[9901,9900],[6469,6468],[661,660]],"tabs":[[3851,3850],[26951,13475],[25873,12936],[4951,2475],[4159,2079],[3697,1848],[2311,1155],[1783,891],[991,495],[463,231],[353,88]],"raw":95,"canon":95},{"M":17463600,"group":[],"tabs":[[5281,2640],[3169,1584],[97,48],[14401,3600],[4801,1200],[3137,784],[1601,400],[577,144],[2017,336],[13441,1680],[10369,1296],[4481,560],[673,48],[257,16],[29569,1232],[25601,400]],"raw":244,"canon":124},{"M":227026800,"group":[[16381,16380],[5851,5850],[2861,2860],[2549,2548]],"tabs":[[1301,1300],[1171,1170],[28081,14040],[23167,11583],[14561,7280],[13729,6864],[10193,5096],[8737,4368],[2081,1040],[1951,975],[1873,936],[79,39],[17551,2925]],"raw":10,"canon":10},{"M":227026800,"extra":[[25225201,12612600,8],[8255521,4127760,0]],"canon":0}];
const run=(stages)=>{
function assert(b){if(!b)throw Error("certificate failure")}
function pow(a,e,m){assert(m<50000000);let r=1;for(;e;e=Math.floor(e/2),a=a*a%m)if(e%2)r=r*a%m;return r}
function pb(a,e,m){let r=1n;for(;e;e>>=1n,a=a*a%m)if(e&1n)r=r*a%m;return r}
function cert(p,d){assert(p>2&&p%2===1&&(p-1)%d===0);for(let q=2;q*q<=p;q++)assert(p%q!==0);
 assert(pb(2n,BigInt(p-1),BigInt(p)*BigInt(p))!==1n&&pow(2,d,p)===1);
 let e=d;for(let q=2;q*q<=e;q++)if(e%q===0){assert(pow(2,d/q,p)!==1);while(e%q===0)e/=q;}if(e>1)assert(pow(2,d/e,p)!==1);
}
function canon(row,L){let vals=[0,...row],best=null;for(let a of vals){let s=vals.map(x=>(x-a+L)%L).sort((a,b)=>a-b).slice(1);let j=0;if(best)while(j<s.length&&s[j]===best[j])j++;if(!best||j<s.length&&s[j]<best[j])best=s;}return best.join(",")}
let init=new Set;cert(3,2);cert(5,4);
for(let a=0;a<=9;a++)for(let b=0;b<=9-a;b++)for(let c=0;c<=9-a-b;c++){let d=9-a-b-c;if((a-b+c-d)%3||(a+2*b-c-2*d)%5)continue;let vals=[...Array(a).fill(0),...Array(b).fill(1),...Array(c).fill(2),...Array(d).fill(3)];let v=vals[0],row=vals.map(x=>(x-v+4)%4).sort((a,b)=>a-b).slice(1);init.add(canon(row,4));}
assert(init.size===4);let B=[...init].map(s=>s.split(",").map(Number)),L=4;
for(let st of stages){let {M}=st;
 if(st.extra){assert(M===L);for(let [p,d,n] of st.extra){cert(p,d);assert(L%d===0);B=B.filter(row=>{let s=1;for(let x of row)s=(s+pow(2,x%d,p))%p;return s===0||pow(p-s,d,p)!==1;});assert(B.length===n);console.log([p,d,n]);}assert(B.length===st.canon);continue;}
 assert(M%L===0);let k=M/L,group=st.group,P=1;
 for(let [p,d] of group){cert(p,d);assert(d===p-1&&M%d===0&&P*p<=Number.MAX_SAFE_INTEGER/9);P*=p;}
 let tabs=st.tabs.map(([p,d])=>{cert(p,d);assert(M%d===0);let A=new Int32Array(d),H=new Uint8Array(p),a=1;for(let i=0;i<d;i++){A[i]=a;H[(p-a)%p]=1;a=a*2%p;}return [p,d,A,H]});
 let out=new Set,raw=0;
 function test(row){for(let [p,d,A,H] of tabs){let a=1;for(let x of row)a+=A[x%d];if(H[a%p])return;}raw++;out.add(canon(row,M));}
 let CRT=group.map(([p,d])=>{let m=BigInt(P/p);return [p,d,m*BigInt(pow(Number(m%BigInt(p)),p-2,p))]});
 let cache=new Map;function W(x){if(cache.has(x))return cache.get(x);let y=0n;for(let [p,d,e] of CRT)y+=e*BigInt(pow(2,x%d,p));let r=Number(y%BigInt(P));cache.set(x,r);return r;}
 for(let base of B){let row=new Array(8);if(!group.length){function dfs(i){if(i===8){test(row);return}for(let a=0;a<k;a++){row[i]=base[i]+L*a;dfs(i+1)}}dfs(0);continue;}
 let vals=Array.from({length:8},(_,i)=>Array.from({length:k},(_,t)=>W(base[i]+L*t))),right=new Map;
 for(let a=0;a<k;a++)for(let b=0;b<k;b++)for(let c=0;c<k;c++)for(let d=0;d<k;d++){let key=(vals[4][a]+vals[5][b]+vals[6][c]+vals[7][d])%P,code=((a*k+b)*k+c)*k+d,arr=right.get(key);if(arr)arr.push(code);else right.set(key,[code]);}
 for(let a=0;a<k;a++)for(let b=0;b<k;b++)for(let c=0;c<k;c++)for(let d=0;d<k;d++){let key=(P-(1+vals[0][a]+vals[1][b]+vals[2][c]+vals[3][d])%P)%P,arr=right.get(key);if(!arr)continue;row[0]=base[0]+L*a;row[1]=base[1]+L*b;row[2]=base[2]+L*c;row[3]=base[3]+L*d;for(let code of arr){let w=code;for(let i=7;i>=4;i--){row[i]=base[i]+L*(w%k);w=Math.floor(w/k)}test(row);}}
 }
 assert(raw===st.raw&&out.size===st.canon);B=[...out].map(s=>s.split(",").map(Number));L=M;console.log([L,raw,B.length]);
}
assert(!B.length);
};
run(stages);
