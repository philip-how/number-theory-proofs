// Exact transfer-collision census, 22 Dec 2026.
// Node.js; every multiplication is an integer below p^3 < 2^53.
// T counts all unordered pairs of distinct valid starts with equal P_k mod p^2.
// R counts exactly the reflected pairs x+y+k+1=p; C counts equal factorial pairs.
const expected = [
  {
    "p": 101,
    "T": 18,
    "R": 8,
    "off": 10,
    "C": 2,
    "max": 2,
    "maxk": 24
  },
  {
    "p": 251,
    "T": 64,
    "R": 34,
    "off": 30,
    "C": 1,
    "max": 3,
    "maxk": 16
  },
  {
    "p": 503,
    "T": 152,
    "R": 72,
    "off": 80,
    "C": 1,
    "max": 3,
    "maxk": 37
  },
  {
    "p": 509,
    "T": 146,
    "R": 64,
    "off": 82,
    "C": 1,
    "max": 3,
    "maxk": 32
  },
  {
    "p": 1009,
    "T": 280,
    "R": 116,
    "off": 164,
    "C": 1,
    "max": 3,
    "maxk": 50
  },
  {
    "p": 1021,
    "T": 270,
    "R": 102,
    "off": 168,
    "C": 1,
    "max": 4,
    "maxk": 354
  },
  {
    "p": 2003,
    "T": 571,
    "R": 269,
    "off": 302,
    "C": 1,
    "max": 5,
    "maxk": 50
  },
  {
    "p": 2039,
    "T": 614,
    "R": 270,
    "off": 344,
    "C": 2,
    "max": 4,
    "maxk": 64
  },
  {
    "p": 3001,
    "T": 835,
    "R": 325,
    "off": 510,
    "C": 2,
    "max": 5,
    "maxk": 260
  },
  {
    "p": 4001,
    "T": 1122,
    "R": 518,
    "off": 604,
    "C": 1,
    "max": 5,
    "maxk": 282
  },
  {
    "p": 4093,
    "T": 1164,
    "R": 502,
    "off": 662,
    "C": 1,
    "max": 5,
    "maxk": 360
  },
  {
    "p": 5003,
    "T": 1525,
    "R": 683,
    "off": 842,
    "C": 2,
    "max": 5,
    "maxk": 1364
  },
  {
    "p": 7001,
    "T": 2115,
    "R": 866,
    "off": 1249,
    "C": 1,
    "max": 5,
    "maxk": 170
  },
  {
    "p": 8191,
    "T": 2398,
    "R": 1102,
    "off": 1296,
    "C": 1,
    "max": 7,
    "maxk": 246
  },
  {
    "p": 10007,
    "T": 2973,
    "R": 1223,
    "off": 1750,
    "C": 3,
    "max": 6,
    "maxk": 1062
  }
];
function census(p) {
  if (!Number.isSafeInteger(p) || p < 3 || p**3 >= 2**53) throw Error("range");
  for (let d=2;d*d<=p;d++) if (p%d===0) throw Error("not prime");
  const m=p*p,a=new Float64Array(p).fill(1);
  let T=0,R=0,max=0,maxk=0,f=1,C=0;
  const fs=new Map([[1,1]]);
  for(let n=1;n<p;n++) {
    f=f*n%m;
    const v=fs.get(f)||0;
    C+=v; fs.set(f,v+1);
  }
  for(let k=1;k<p;k++) {
    const map=new Map(); let t=0;
    for(let x=0;x+k<p;x++) {
      const z=a[x]=a[x]*(x+k)%m;
      const c=map.get(z)||0;
      t+=c; map.set(z,c+1);
      // y<x already has its length-k value in the in-place array.
      const y=p-1-k-x;
      if(y>=0&&y<x&&a[y]===z) R++;
    }
    T+=t;
    if(t>max){max=t;maxk=k;}
  }
  return {p,T,R,off:T-R,C,max,maxk};
}
for(const e of expected) {
  const a=census(e.p);
  if(JSON.stringify(a)!==JSON.stringify(e)) throw Error(JSON.stringify({expected:e,actual:a}));
  console.log(JSON.stringify(a));
}
console.log("All exact counts verified.");
