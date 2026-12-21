// node checks/factorial-c209-predecessor-verify.cjs checks/factorial-c209-predecessor-witnesses.csv
const fs = require("node:fs");
function need(x, msg) { if (!x) throw new Error(msg); }
const raw = fs.readFileSync(process.argv[2], "utf8").trim().split(/\r?\n/);
need(raw.shift() === "c,n,p" && raw.length === 208, "expected header and 208 rows");
const fact = [1n];
for (let n = 1; n <= 197; n++) fact[n] = fact[n-1] * BigInt(n);
let maxN = 0, maxP = 0;
for (let i = 0; i < raw.length; i++) {
  const line = raw[i];
  need(/^\d+,\d+,\d+$/.test(line), "bad syntax");
  const [c,n,p] = line.split(",").map(Number);
  need(c === i+1 && n >= 2 && n <= 197 && p >= 2 && p <= 197, "out of range or wrong label: " + line);
  for (let d = 2; d*d <= p; d++) need(p%d !== 0, "not prime: " + p);
  need((fact[n] + BigInt(c)) % (BigInt(p)**2n) === 0n, "not divisible: " + line);
  maxN = Math.max(maxN,n);
  maxP = Math.max(maxP,p);
}
console.log("Verified c=1..208; maximum witness n=" + maxN + ", p=" + maxP);

for (let p = 2; p <= 197; p++) {
  let prime = true;
  for (let d = 2; d*d <= p; d++) if (p%d === 0) { prime = false; break; }
  if (!prime) continue;
  const m = BigInt(p)**2n;
  let r = 1n;
  for (let n = 1; n <= 2*p; n++) {
    r = (r * BigInt(n)) % m;
    need((r + 209n) % m !== 0n, "shift 209 fails at " + n + ", " + p);
  }
  need(r === 0n, "factorial did not stabilize");
}
console.log("Verified shift 209 survives all n >= 1 at p <= 197.");
