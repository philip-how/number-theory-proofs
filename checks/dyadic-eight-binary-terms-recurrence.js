// Exact standalone Node.js checker; signs +1 and -1 for 2^n+sign*c.
const stages = [[12,[[13,12],[7,3]],400,19],[60,[[61,60],[11,10],[41,20],[31,5],[151,15],[331,30],[1321,60]],992,270],[180,[[181,180],[37,36],[19,18],[73,9],[631,45]],35,34],[540,[[541,540],[271,135],[811,270],[15121,270]],339,147],[1080,[[2161,1080],[17,8],[433,72],[241,24],[21601,1080]],4282,2322],[3240,[[1621,1620],[163,162],[1297,648],[3889,648],[6481,810],[9721,810],[2593,81]],256,256],[22680,[[2269,2268],[757,756],[421,420],[379,378],[211,210],[1009,504],[71,35],[28351,2835],[3361,168],[21169,504]],208,189],[113400,[[701,700],[101,100],[12601,6300],[2801,1400],[401,200],[1051,350],[251,50],[4201,525],[7351,525],[601,25],[1801,25]],1540,1219],[1474200,[[16381,16380],[5851,5850],[1301,1300],[1171,1170],[547,546],[28081,14040],[1951,975],[1873,936],[79,39],[10531,3510],[17551,2925],[15601,2600],[937,117],[7151,325]],161,144],[4422600,[[17011,17010],[12637,12636],[487,243]],145,145],[8845200,[[14561,7280],[8737,4368],[2081,1040],[97,48],[14401,3600],[4801,1200],[1601,400],[577,144],[2017,336],[13441,1680],[10369,1296],[4993,624],[4481,560],[673,48],[5153,112],[25601,400]],256,171],[17690400,[[20161,10080],[12097,6048],[8641,4320],[449,224],[193,96],[9601,2400],[1153,288],[2689,224],[6337,288],[23041,480]],366,265]];
const minusCounts = [[372,23],[1100,208],[21,21],[234,164],[3985,2013],[256,256],[211,211],[2752,2752],[47,47],[60,60],[53,53],[106,106]];
const plusFinal = [[33601,5600,250],[34273,1008,247],[39313,19656,228],[43201,7200,214],[55201,1200,169],[62401,31200,103],[65537,32,96],[72577,18144,87],[77761,38880,58],[93601,23400,2],[101089,5616,0]];
const minusFinal = [[127,7,88],[257,16,85],[6553,117,83],[26209,2184,71],[33601,5600,59],[37441,1440,57],[39313,19656,37],[43201,7200,32],[45361,22680,16],[51031,8505,15],[62401,31200,12],[72577,18144,10],[77761,38880,4],[109201,54600,0]];
const run = (stages,final,sign)=>{
function assert(b){if(!b)throw Error("certificate failure")}
function pow(a,e,m){assert(m<50000000);let r=1;for(;e;e=Math.floor(e/2),a=a*a%m)if(e%2)r=r*a%m;return r}
function pb(a,e,m){let r=1n;for(;e;e>>=1n,a=a*a%m)if(e&1n)r=r*a%m;return r}
function cert(p,d){assert(p>2&&p%2===1&&(p-1)%d===0);for(let q=2;q*q<=p;q++)assert(p%q!==0);
 assert(pb(2n,BigInt(p-1),BigInt(p)*BigInt(p))!==1n&&pow(2,d,p)===1);
 let e=d;for(let q=2;q*q<=e;q++)if(e%q===0){assert(pow(2,d/q,p)!==1);while(e%q===0)e/=q;}if(e>1)assert(pow(2,d/e,p)!==1);
}
function canon(row,L){let vals=[0,...row],best=null;for(let a of vals){let s=vals.map(x=>(x-a+L)%L).sort((a,b)=>a-b).slice(1);let j=0;if(best){while(j<s.length&&s[j]===best[j])j++;}if(!best||j<s.length&&s[j]<best[j])best=s;}return best.join(",")}
let init=new Set;cert(3,2);cert(5,4);
for(let a=0;a<=8;a++)for(let b=0;b<=8-a;b++)for(let c=0;c<=8-a-b;c++){let d=8-a-b-c;if((a-b+c-d)%3||(a+2*b-c-2*d)%5)continue;let vals=[...Array(a).fill(0),...Array(b).fill(1),...Array(c).fill(2),...Array(d).fill(3)];let best=null;for(let v of vals){let row=vals.map(x=>(x-v+4)%4).sort((a,b)=>a-b).slice(1);let s=canon(row,4);if(best===null||s<best)best=s;}init.add(best);}
assert(init.size===4);let B=[...init].map(s=>s.split(",").map(Number)),L=4;
for(let [M,checks,expectedRaw,expectedCanon] of stages){
 assert(M%L===0);let k=M/L,group=[],P=1;
 for(let [p,d] of checks){cert(p,d);assert(M%d===0);if(d===p-1&&P*p<=Number.MAX_SAFE_INTEGER/8){group.push([p,d]);P*=p}}
 let G=new Set(group.map(x=>x[0])),tabs=checks.filter(x=>!G.has(x[0])).map(([p,d])=>{let A=new Int32Array(d),H=new Uint8Array(p);let a=1;for(let i=0;i<d;i++){A[i]=a;H[(p-sign*a)%p]=1;a=a*2%p;}return [p,d,A,H]});
 let out=new Set,raw=0;
 function test(row){for(let [p,d,A,H] of tabs){let a=1;for(let x of row)a+=A[x%d];if(H[a%p])return;}raw++;out.add(canon(row,M));}
 let CRT=group.map(([p,d])=>{let m=BigInt(P/p);return [p,d,m*BigInt(pow(Number(m%BigInt(p)),p-2,p))]});
 let cache=new Map;function W(x){if(cache.has(x))return cache.get(x);let y=0n;for(let [p,d,e] of CRT)y+=e*BigInt(pow(2,x%d,p));let r=Number(y%BigInt(P));cache.set(x,r);return r;}
 for(let base of B){let row=new Array(7);if(!group.length){function dfs(i){if(i===7){test(row);return}for(let a=0;a<k;a++){row[i]=base[i]+L*a;dfs(i+1)}}dfs(0);continue;}
  let vals=Array.from({length:7},(_,i)=>Array.from({length:k},(_,t)=>W(base[i]+L*t))),right=new Map;
  for(let a=0;a<k;a++)for(let b=0;b<k;b++)for(let c=0;c<k;c++)for(let d=0;d<k;d++){
   let key=(vals[3][a]+vals[4][b]+vals[5][c]+vals[6][d])%P,code=((a*k+b)*k+c)*k+d,arr=right.get(key);
   if(arr)arr.push(code);else right.set(key,[code]);}
  for(let a=0;a<k;a++)for(let b=0;b<k;b++)for(let c=0;c<k;c++){
   let key=(P-(1+vals[0][a]+vals[1][b]+vals[2][c])%P)%P,arr=right.get(key);if(!arr)continue;
   row[0]=base[0]+L*a;row[1]=base[1]+L*b;row[2]=base[2]+L*c;
   for(let code of arr){let w=code;for(let i=6;i>=3;i--){row[i]=base[i]+L*(w%k);w=Math.floor(w/k)}test(row);}
  }
 }
 assert(raw===expectedRaw&&out.size===expectedCanon);B=[...out].map(x=>x.split(",").map(Number));L=M;console.log([L,raw,B.length]);
}
for(let [p,d,n] of final){cert(p,d);assert(L%d===0);B=B.filter(row=>{let s=1;for(let x of row)s=(s+pow(2,x%d,p))%p;return s===0||pow((p-sign*s)%p,d,p)!==1;});assert(B.length===n);console.log([p,d,n]);}
assert(!B.length);
};
run(stages,plusFinal,1);
run(stages.map(([M,checks],i)=>[M,checks,...minusCounts[i]]),minusFinal,-1);
