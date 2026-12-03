const fs=require('fs'),vm=require('vm'),assert=require('assert');const R='/Users/EvanBelfi/Documents/Projects/GHIN-Unified-Dashboard',L='/Users/EvanBelfi/Documents/GHIN Handicapping Dashboard';
const d=JSON.parse(fs.readFileSync(R+'/data/processed/ghin_live.json')),old=JSON.parse(fs.readFileSync(L+'/backups/gps-before-refresh-2026-12-02/ghin_live.json'));
for(const k of Object.keys(old).filter(k=>!['reportMonth','gps','gpsSnapshot','gpsAutoRenew','gpsTenure','gpsRefresh'].includes(k)))assert.deepStrictEqual(d[k],old[k]);
const sort=rows=>rows.slice().sort((a,b)=>(a.activity_month+a.activity_status).localeCompare(b.activity_month+b.activity_status));assert.deepStrictEqual(sort(d.gps.filter(r=>r.activity_month<'2026-11-01')),sort(old.gps.filter(r=>r.activity_month<'2026-11-01')));
assert.equal(d.gps.filter(r=>r.activity_month==='2026-11-01').length,12);assert.equal(new Set(d.gps.map(r=>r.activity_month+r.activity_status)).size,d.gps.length);
assert.equal(d.gpsSnapshot.activeFlagged,103000);assert.equal(d.gpsSnapshot.currentDates+d.gpsSnapshot.outsideDates+d.gpsSnapshot.missingDates,103000);
const ctx=vm.createContext({GHIN_LIVE_DATA:d,fmt:n=>Number(n).toLocaleString('en-US'),short:String,pct:n=>(n*100).toFixed(1)+'%',esc:String,render(){}});vm.runInContext(fs.readFileSync(R+'/scripts/ghin_live_view.js','utf8'),ctx);
for(const k of ['new','renewed','canceled','expired'])for(const m of ['ytd','annual','monthly']){const h=vm.runInContext(`gpsTrendModes['${k}']='${m}';gpsActivityTrend('${k}')`,ctx);assert(!h.includes('NaN')&&!h.includes('undefined'));assert(h.includes('December 2, 2026'));}
const h=vm.runInContext('advancedGps()',ctx);for(const s of ['103,000','2,047','4,061','November New Subscribers','January–November','December 2, 2026'])assert(h.includes(s),s);assert(!h.includes('October New Subscribers'));
console.log('PASS: 12 GPS chart modes, November partition, current subscriber reconciliation, prior-month preservation, and unchanged Trials.');
